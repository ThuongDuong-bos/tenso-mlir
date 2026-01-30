//====- LowerToAffineLoops.cpp - Partial lowering from Tenso to Affine+MemRef --===//
//
// Lowers a subset of tenso ops to affine loops + memref + arith.
// Keeps tenso.print as a "still-high-level" op, but updates its operands
// (TensorType -> MemRefType).
//
// This expects that shapes are already resolved (RankedTensorType).
//
//===----------------------------------------------------------------------===//

#include "tenso/Dialect.h"
#include "tenso/Passes.h"  

#include "mlir/Dialect/Affine/IR/AffineOps.h"
#include "mlir/Dialect/Affine/Utils.h" 
#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Dialect/MemRef/IR/MemRef.h"
#include "mlir/IR/BuiltinDialect.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Transforms/DialectConversion.h"

#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/Sequence.h"

using namespace mlir;

//===----------------------------------------------------------------------===//
// Helpers
//===----------------------------------------------------------------------===//

static MemRefType convertTensorToMemRef(RankedTensorType type) {
  return MemRefType::get(type.getShape(), type.getElementType());
}

static Value insertAllocAndDealloc(MemRefType type, Location loc,
                                   PatternRewriter &rewriter) {
  auto alloc = memref::AllocOp::create(rewriter, loc, type);

  // Allocate at the beginning of the block.
  Block *parentBlock = alloc->getBlock();
  alloc->moveBefore(&parentBlock->front());

  // Deallocate at the end of the block (assumes simple control flow).
  auto dealloc = memref::DeallocOp::create(rewriter, loc, alloc);
  dealloc->moveBefore(&parentBlock->back());

  return alloc;
}



using LoopIterationFn = function_ref<Value(OpBuilder &builder, ValueRange ivs)>;

/// Lower an op with a single RankedTensorType result to loops that fill a memref.
/// Handles rank-0 tensors as a special case (no loops).
static void lowerOpToLoops(Operation *op, PatternRewriter &rewriter,
                           LoopIterationFn processIteration) {
  auto tensorType = llvm::cast<RankedTensorType>(op->getResult(0).getType());
  Location loc = op->getLoc();

  MemRefType memRefType = convertTensorToMemRef(tensorType);
  Value alloc = insertAllocAndDealloc(memRefType, loc, rewriter);

  int64_t rank = tensorType.getRank();
  if (rank == 0) {
    // rank-0 "tensor<f64>" -> memref<f64>, store with empty indices
    Value v = processIteration(rewriter, /*ivs=*/ValueRange{});
    affine::AffineStoreOp::create(rewriter, loc, v, alloc, ValueRange{});
    rewriter.replaceOp(op, alloc);
    return;
  }

  SmallVector<int64_t, 4> lbs(rank, 0);
  SmallVector<int64_t, 4> steps(rank, 1);

  affine::buildAffineLoopNest(
      rewriter, loc, lbs, tensorType.getShape(), steps,
      [&](OpBuilder &nestedBuilder, Location nestedLoc, ValueRange ivs) {
        Value v = processIteration(nestedBuilder, ivs);
        affine::AffineStoreOp::create(nestedBuilder, nestedLoc, v, alloc, ivs);
      });

  rewriter.replaceOp(op, alloc);
}

/// Create a float constant "0.0" of the given element type.
static Value createFloatZero(OpBuilder &b, Location loc, Type elemTy) {
  if (auto fTy = llvm::dyn_cast<FloatType>(elemTy))
    return arith::ConstantOp::create(b, loc, b.getFloatAttr(fTy, 0.0));
  // If you later support ints, handle it here.
  return nullptr;
}

//===----------------------------------------------------------------------===//
// Patterns
//===----------------------------------------------------------------------===//

namespace {

template <typename TensoOp, typename LoweredArithOp>
struct ElementwiseBinaryLowering : public OpConversionPattern<TensoOp> {
  using OpConversionPattern<TensoOp>::OpConversionPattern;
  using OpAdaptor = typename OpConversionPattern<TensoOp>::OpAdaptor;

  LogicalResult matchAndRewrite(TensoOp op, OpAdaptor adaptor,
                                ConversionPatternRewriter &rewriter) const final {
    Location loc = op.getLoc();

    // Result must be ranked tensor.
    auto outTensorTy =
        llvm::dyn_cast<RankedTensorType>(op->getResult(0).getType());
    if (!outTensorTy)
      return rewriter.notifyMatchFailure(op, "expected ranked tensor result");

    // Use converted operands from adaptor (Toy style).
    Value lhs = adaptor.getLhs();
    Value rhs = adaptor.getRhs();
    if (!llvm::isa<MemRefType>(lhs.getType()) || !llvm::isa<MemRefType>(rhs.getType()))
      return rewriter.notifyMatchFailure(op, "expected memref operands (converted)");

    lowerOpToLoops(op, rewriter, [&](OpBuilder &b, ValueRange ivs) -> Value {
      Value a = affine::AffineLoadOp::create(b, loc, lhs, ivs);
      Value c = affine::AffineLoadOp::create(b, loc, rhs, ivs);
      return LoweredArithOp::create(b, loc, a, c);
    });

    return success();
  }
};

// tenso.add -> arith.addf inside loops
using AddOpLowering = ElementwiseBinaryLowering<tenso::AddOp, arith::AddFOp>;

// struct MatMulOpLowering : public OpRewritePattern<tenso::MulOp> {
//   using OpRewritePattern<tenso::MulOp>::OpRewritePattern;

//   LogicalResult matchAndRewrite(tenso::MulOp op,
//                                 PatternRewriter &rewriter) const override {
//     Location loc = op.getLoc();

//     Value lhs = op.getLhs();
//     Value rhs = op.getRhs();
struct MatMulOpLowering : public OpConversionPattern<tenso::MulOp> {
  using OpConversionPattern<tenso::MulOp>::OpConversionPattern;

  LogicalResult matchAndRewrite(tenso::MulOp op, OpAdaptor adaptor,
                                ConversionPatternRewriter &rewriter) const final {
    Location loc = op.getLoc();

    Value lhs = adaptor.getLhs();
    Value rhs = adaptor.getRhs();

    auto lhsTy = llvm::dyn_cast<MemRefType>(lhs.getType());
    auto rhsTy = llvm::dyn_cast<MemRefType>(rhs.getType());
    if (!lhsTy || !rhsTy)
      return rewriter.notifyMatchFailure(op, "expected memref operands");

    if (lhsTy.getRank() != 2 || rhsTy.getRank() != 2)
      return rewriter.notifyMatchFailure(op, "matmul expects rank-2 memrefs");

    int64_t M = lhsTy.getDimSize(0);
    int64_t K1 = lhsTy.getDimSize(1);
    int64_t K2 = rhsTy.getDimSize(0);
    int64_t N = rhsTy.getDimSize(1);

    if (K1 != K2)
      return rewriter.notifyMatchFailure(op, "lhs dim1 must match rhs dim0");

    // Result type comes from the op result (after shape inference).
    auto outTensorTy =
        llvm::dyn_cast<RankedTensorType>(op.getResult().getType());
    if (!outTensorTy || outTensorTy.getRank() != 2)
      return rewriter.notifyMatchFailure(op, "expected ranked 2D tensor result");

    // Allocate result memref<MxN>.
    MemRefType outMemRefTy = convertTensorToMemRef(outTensorTy);
    Value outAlloc = insertAllocAndDealloc(outMemRefTy, loc, rewriter);

    // Pre-build index constants 0..max(M,N,K)
    int64_t maxDim = std::max({M, N, K1});
    SmallVector<Value, 8> idxCst;
    idxCst.reserve(std::max<int64_t>(maxDim, 1));
    for (int64_t i = 0; i < std::max<int64_t>(maxDim, 1); ++i)
      idxCst.push_back(arith::ConstantIndexOp::create(rewriter, loc, i));

    // Helper for 0.0
    Type elemTy = outMemRefTy.getElementType();
    Value zero = createFloatZero(rewriter, loc, elemTy);
    if (!zero)
      return rewriter.notifyMatchFailure(op, "unsupported element type");

    // for i in [0..M)
    //   for j in [0..N)
    //     acc = 0
    //     for k in [0..K)
    //       acc += A[i,k] * B[k,j]
    //     C[i,j] = acc
    affine::AffineForOp iLoop =
        affine::AffineForOp::create(rewriter, loc, 0, M, 1);
    rewriter.setInsertionPointToStart(iLoop.getBody());

    affine::AffineForOp jLoop =
        affine::AffineForOp::create(rewriter, loc, 0, N, 1);
    rewriter.setInsertionPointToStart(jLoop.getBody());

    // We'll store acc in a rank-0 memref to avoid SSA phi issues in affine.
    // (Simple and common in tutorials.)
    auto accTy = MemRefType::get({}, elemTy);
    Value accAlloc = memref::AllocaOp::create(rewriter, loc, accTy);
    affine::AffineStoreOp::create(rewriter, loc, zero, accAlloc, ValueRange{});

    affine::AffineForOp kLoop =
        affine::AffineForOp::create(rewriter, loc, 0, K1, 1);
    rewriter.setInsertionPointToStart(kLoop.getBody());

    Value i = iLoop.getInductionVar();
    Value j = jLoop.getInductionVar();
    Value k = kLoop.getInductionVar();

    // load A[i,k], B[k,j]
    Value a = affine::AffineLoadOp::create(rewriter, loc, lhs, ValueRange{i, k});
    Value b = affine::AffineLoadOp::create(rewriter, loc, rhs, ValueRange{k, j});
    Value prod = arith::MulFOp::create(rewriter, loc, a, b);

    // acc = acc + prod
    Value acc = affine::AffineLoadOp::create(rewriter, loc, accAlloc, ValueRange{});
    Value sum = arith::AddFOp::create(rewriter, loc, acc, prod);
    affine::AffineStoreOp::create(rewriter, loc, sum, accAlloc, ValueRange{});

    // After k-loop, store acc into C[i,j]
    rewriter.setInsertionPointAfter(kLoop);
    Value accFinal =
        affine::AffineLoadOp::create(rewriter, loc, accAlloc, ValueRange{});
    affine::AffineStoreOp::create(rewriter, loc, accFinal, outAlloc,
                                  ValueRange{i, j});

    // Replace the original op with the result memref.
    rewriter.replaceOp(op, outAlloc);
    return success();
  }
};

struct ConstantOpLowering : public OpConversionPattern<tenso::ConstantOp> {
  using OpConversionPattern<tenso::ConstantOp>::OpConversionPattern;

  LogicalResult matchAndRewrite(tenso::ConstantOp op, OpAdaptor adaptor,
                                ConversionPatternRewriter &rewriter) const final {
    Location loc = op.getLoc();

    auto tensorTy = llvm::dyn_cast<RankedTensorType>(op.getResult().getType());
    if (!tensorTy)
      return rewriter.notifyMatchFailure(op, "expected ranked tensor result");

    DenseElementsAttr valueAttr = op.getValue(); // adjust if accessor differs

    MemRefType memrefTy = convertTensorToMemRef(tensorTy);
    Value alloc = insertAllocAndDealloc(memrefTy, loc, rewriter);

    ArrayRef<int64_t> shape = memrefTy.getShape();

    SmallVector<Value, 8> constIdx;
    int64_t maxDim = shape.empty() ? 1 : *llvm::max_element(shape);
    for (int64_t i = 0; i < maxDim; ++i)
      constIdx.push_back(arith::ConstantIndexOp::create(rewriter, loc, i));

    // Rank-0 case
    if (shape.empty()) {
      auto it = valueAttr.value_begin<FloatAttr>();
      Value c = arith::ConstantOp::create(rewriter, loc, *it);
      affine::AffineStoreOp::create(rewriter, loc, c, alloc, ValueRange{});
      rewriter.replaceOp(op, alloc);
      return success();
    }

    SmallVector<Value, 4> indices;
    auto it = valueAttr.value_begin<FloatAttr>();

    std::function<void(unsigned)> storeRec = [&](unsigned dim) {
      if (dim == shape.size()) {
        Value c = arith::ConstantOp::create(rewriter, loc, *it++);
        affine::AffineStoreOp::create(rewriter, loc, c, alloc, indices);
        return;
      }
      for (int64_t i = 0; i < shape[dim]; ++i) {
        indices.push_back(constIdx[i]);
        storeRec(dim + 1);
        indices.pop_back();
      }
    };

    storeRec(0);

    rewriter.replaceOp(op, alloc);
    return success();
  }
};




struct TransposeOpLowering : public OpConversionPattern<tenso::TransposeOp> {
  using OpConversionPattern<tenso::TransposeOp>::OpConversionPattern;

  LogicalResult matchAndRewrite(tenso::TransposeOp op, OpAdaptor adaptor,
                                ConversionPatternRewriter &rewriter) const final {
    Location loc = op.getLoc();
    Value input = adaptor.getInput();
    if (!llvm::isa<MemRefType>(input.getType()))
      return rewriter.notifyMatchFailure(op, "expected memref input");

    lowerOpToLoops(op, rewriter, [&](OpBuilder &b, ValueRange ivs) -> Value {
      SmallVector<Value, 2> rev(llvm::reverse(ivs));
      return affine::AffineLoadOp::create(b, loc, input, rev);
    });
    return success();
  }
};


/// tenso.dot lowering:
/// Interpreted here as "sum(elementwise(lhs * rhs))" returning a rank-0 scalar.
/// (Because your inferShapes() sets result to tensor<f64>).
struct DotOpLowering : public OpConversionPattern<tenso::DotOp> {
  using OpConversionPattern<tenso::DotOp>::OpConversionPattern;

  LogicalResult matchAndRewrite(tenso::DotOp op, OpAdaptor adaptor,
                                ConversionPatternRewriter &rewriter) const final {
    Location loc = op.getLoc();
    Value lhs = adaptor.getLhs();
    Value rhs = adaptor.getRhs();

    auto lhsTy = llvm::dyn_cast<MemRefType>(lhs.getType());
    auto rhsTy = llvm::dyn_cast<MemRefType>(rhs.getType());
    if (!lhsTy || !rhsTy)
      return rewriter.notifyMatchFailure(op, "expected memref operands");

    if (lhsTy.getShape() != rhsTy.getShape())
      return rewriter.notifyMatchFailure(op, "dot expects same shape");

    auto outTensorTy = llvm::dyn_cast<RankedTensorType>(op.getResult().getType());
    if (!outTensorTy || outTensorTy.getRank() != 0)
      return rewriter.notifyMatchFailure(op, "expected rank-0 tensor result");

    MemRefType outMemRefTy = convertTensorToMemRef(outTensorTy);
    Value outAlloc = insertAllocAndDealloc(outMemRefTy, loc, rewriter);

    Value zero = createFloatZero(rewriter, loc, outMemRefTy.getElementType());
    affine::AffineStoreOp::create(rewriter, loc, zero, outAlloc, ValueRange{});

    int64_t rank = lhsTy.getRank();
    SmallVector<int64_t, 4> lbs(rank, 0), steps(rank, 1);

    affine::buildAffineLoopNest(
        rewriter, loc, lbs, lhsTy.getShape(), steps,
        [&](OpBuilder &b, Location nestedLoc, ValueRange ivs) {
          Value a = affine::AffineLoadOp::create(b, nestedLoc, lhs, ivs);
          Value c = affine::AffineLoadOp::create(b, nestedLoc, rhs, ivs);
          Value prod = arith::MulFOp::create(b, nestedLoc, a, c);

          Value acc = affine::AffineLoadOp::create(b, nestedLoc, outAlloc, ValueRange{});
          Value sum = arith::AddFOp::create(b, nestedLoc, acc, prod);
          affine::AffineStoreOp::create(b, nestedLoc, sum, outAlloc, ValueRange{});
        });

    rewriter.replaceOp(op, outAlloc);
    return success();
  }
};


/// Keep tenso.print, but update operands to the converted ones.
/// (Same as Toy's PrintOpLowering.)
struct PrintOpLowering : public OpConversionPattern<tenso::PrintOp> {
  using OpConversionPattern<tenso::PrintOp>::OpConversionPattern;

  LogicalResult matchAndRewrite(tenso::PrintOp op, OpAdaptor adaptor,
                                ConversionPatternRewriter &rewriter) const final {
    rewriter.modifyOpInPlace(op, [&] { op->setOperands(adaptor.getOperands()); });
    return success();
  }
};

} // namespace

//===----------------------------------------------------------------------===//
// Pass
//===----------------------------------------------------------------------===//

namespace {
struct TensoToAffineLoweringPass
    : public PassWrapper<TensoToAffineLoweringPass, OperationPass<ModuleOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(TensoToAffineLoweringPass)

  StringRef getArgument() const override { return "tenso-to-affine"; }
  StringRef getDescription() const override {
    return "Partially lower tenso ops to affine loops + memref + arith";
  }

  void getDependentDialects(DialectRegistry &registry) const override {
    registry.insert<affine::AffineDialect, arith::ArithDialect, func::FuncDialect,
                    memref::MemRefDialect, BuiltinDialect>();
  }

  void runOnOperation() final;
};
} // namespace

void TensoToAffineLoweringPass::runOnOperation() {
  MLIRContext &ctx = getContext();
  ConversionTarget target(ctx);

  // Legal dialects after lowering.
  target.addLegalDialect<affine::AffineDialect, arith::ArithDialect,
                         func::FuncDialect, memref::MemRefDialect,
                         BuiltinDialect>();

  // Make the whole tenso dialect illegal...
  target.addIllegalDialect<tenso::TensoDialect>();

  // ...except keep tenso.print legal *only if* it no longer has tensor operands.
  target.addDynamicallyLegalOp<tenso::PrintOp>([](tenso::PrintOp op) {
    return llvm::none_of(op->getOperandTypes(), [](Type t) {
      return llvm::isa<TensorType>(t);
    });
  });

  RewritePatternSet patterns(&ctx);

  patterns.add<ConstantOpLowering, AddOpLowering, MatMulOpLowering,
             TransposeOpLowering, DotOpLowering, PrintOpLowering>(&ctx);


  if (failed(applyPartialConversion(getOperation(), target, std::move(patterns))))
    signalPassFailure();
}

// Factory (hook into your tenso/Passes.h + Passes.cpp)
std::unique_ptr<Pass> tenso::createLowerToAffinePass() {
  return std::make_unique<TensoToAffineLoweringPass>();
}
