//====- LowerToLLVM.cpp - Lowering from Tenso+Affine+Arith+Func+MemRef to LLVM -===//
//
// Full lowering to LLVM dialect.
// - Lowers tenso.print to SCF loops that call printf for each element.
// - Uses existing MLIR conversions for Affine/SCF/Arith/MemRef/Func to LLVM.
//
// Expected pipeline:
//   tenso-to-affine
//   (optional affine optimizations)
//   tenso-to-llvm
//
//===----------------------------------------------------------------------===//

#include "tenso/Dialect.h"
#include "tenso/Passes.h"

#include "mlir/Conversion/AffineToStandard/AffineToStandard.h"
#include "mlir/Conversion/ArithToLLVM/ArithToLLVM.h"
#include "mlir/Conversion/ControlFlowToLLVM/ControlFlowToLLVM.h"
#include "mlir/Conversion/FuncToLLVM/ConvertFuncToLLVM.h"
#include "mlir/Conversion/FuncToLLVM/ConvertFuncToLLVMPass.h"
#include "mlir/Conversion/LLVMCommon/ConversionTarget.h"
#include "mlir/Conversion/LLVMCommon/TypeConverter.h"
#include "mlir/Conversion/MemRefToLLVM/MemRefToLLVM.h"
#include "mlir/Conversion/SCFToControlFlow/SCFToControlFlow.h"

#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Dialect/LLVMIR/LLVMDialect.h"
#include "mlir/Dialect/LLVMIR/LLVMTypes.h"
#include "mlir/Dialect/MemRef/IR/MemRef.h"
#include "mlir/Dialect/SCF/IR/SCF.h"

#include "mlir/IR/BuiltinAttributes.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Support/LLVM.h"
#include "mlir/Transforms/DialectConversion.h"

#include "llvm/ADT/ArrayRef.h"
#include "llvm/Support/Casting.h"

using namespace mlir;

//===----------------------------------------------------------------------===//
// TensoToLLVM: Print lowering
//===----------------------------------------------------------------------===//

namespace {

/// Lowers `tenso.print(memref<...xf64>)` to nested scf.for loops that call printf.
class PrintOpLowering : public OpConversionPattern<tenso::PrintOp> {
public:
  using OpConversionPattern<tenso::PrintOp>::OpConversionPattern;

  LogicalResult matchAndRewrite(tenso::PrintOp op, OpAdaptor adaptor,
                                ConversionPatternRewriter &rewriter) const override {
    MLIRContext *context = rewriter.getContext();
    Location loc = op.getLoc();

    // After tenso-to-affine, print should see a memref operand.
    auto memRefType = llvm::dyn_cast<MemRefType>(op.getInput().getType());
    if (!memRefType)
      return rewriter.notifyMatchFailure(op, "expected memref operand after tenso-to-affine");

    // (Optional) only handle f64 for now to match your project.
    if (!memRefType.getElementType().isF64())
      return rewriter.notifyMatchFailure(op, "expected memref element type f64");

    ArrayRef<int64_t> shape = memRefType.getShape();
    ModuleOp module = op->getParentOfType<ModuleOp>();

    // Get or insert printf declaration and global format strings.
    FlatSymbolRefAttr printfRef = getOrInsertPrintf(rewriter, module);
    Value fmt = getOrCreateGlobalString(loc, rewriter, "frmt_spec",
                                        StringRef("%f \0", 4), module);
    Value nl = getOrCreateGlobalString(loc, rewriter, "nl",
                                       StringRef("\n\0", 2), module);


    if (shape.empty()) {
      Value elem = memref::LoadOp::create(rewriter, loc, op.getInput(), ValueRange{});
      LLVM::CallOp::create(rewriter, loc, getPrintfType(context), printfRef,
                           ArrayRef<Value>({fmt, elem}));
      LLVM::CallOp::create(rewriter, loc, getPrintfType(context), printfRef,
                           ArrayRef<Value>{nl});
      rewriter.eraseOp(op);
      return success();
    }
    
    // Build a loop nest for each dimension.
    SmallVector<Value, 4> ivs;
    for (unsigned dim = 0, e = shape.size(); dim != e; ++dim) {
      // NOTE: For dynamic shapes, you'd need memref.dim here.
      if (shape[dim] == ShapedType::kDynamic)
        return rewriter.notifyMatchFailure(op, "dynamic shapes not supported in print yet");

      Value lb = arith::ConstantIndexOp::create(rewriter, loc, 0);
      Value ub = arith::ConstantIndexOp::create(rewriter, loc, shape[dim]);
      Value step = arith::ConstantIndexOp::create(rewriter, loc, 1);

      auto loop = scf::ForOp::create(rewriter, loc, lb, ub, step);

      // Clear default loop body contents and rebuild.
      for (Operation &nested : llvm::make_early_inc_range(*loop.getBody()))
        rewriter.eraseOp(&nested);

      ivs.push_back(loop.getInductionVar());

      // Terminate loop body.
      rewriter.setInsertionPointToEnd(loop.getBody());

      // Print newline after each row (all but innermost dimension).
      if (dim != e - 1) {
        LLVM::CallOp::create(rewriter, loc, getPrintfType(context), printfRef, nl);
      }
      scf::YieldOp::create(rewriter, loc);

      // Next loop goes inside the current loop.
      rewriter.setInsertionPointToStart(loop.getBody());
    }

    // Load current element and print it.
    Value elem = memref::LoadOp::create(rewriter, loc, op.getInput(), ivs);
    LLVM::CallOp::create(rewriter, loc, getPrintfType(context), printfRef,
                         ArrayRef<Value>({fmt, elem}));

    rewriter.eraseOp(op);
    return success();
  }

private:
  // printf: i32 (i8*, ...)
  static LLVM::LLVMFunctionType getPrintfType(MLIRContext *context) {
    auto i32Ty = IntegerType::get(context, 32);
    auto i8PtrTy = LLVM::LLVMPointerType::get(context);
    return LLVM::LLVMFunctionType::get(i32Ty, i8PtrTy, /*isVarArg=*/true);
  }

  static FlatSymbolRefAttr getOrInsertPrintf(PatternRewriter &rewriter, ModuleOp module) {
    MLIRContext *context = module.getContext();
    if (module.lookupSymbol<LLVM::LLVMFuncOp>("printf"))
      return SymbolRefAttr::get(context, "printf");

    PatternRewriter::InsertionGuard guard(rewriter);
    rewriter.setInsertionPointToStart(module.getBody());
    LLVM::LLVMFuncOp::create(rewriter, module.getLoc(), "printf", getPrintfType(context));
    return SymbolRefAttr::get(context, "printf");
  }

  static Value getOrCreateGlobalString(Location loc, OpBuilder &builder,
                                       StringRef name, StringRef value,
                                       ModuleOp module) {
    LLVM::GlobalOp global = module.lookupSymbol<LLVM::GlobalOp>(name);
    if (!global) {
      OpBuilder::InsertionGuard guard(builder);
      builder.setInsertionPointToStart(module.getBody());

      auto i8Ty = IntegerType::get(builder.getContext(), 8);
      auto type = LLVM::LLVMArrayType::get(i8Ty, value.size());
      global = LLVM::GlobalOp::create(builder, loc, type, /*isConstant=*/true,
                                      LLVM::Linkage::Internal, name,
                                      builder.getStringAttr(value),
                                      /*alignment=*/0);
    }

    Value globalPtr = LLVM::AddressOfOp::create(builder, loc, global);
    Value c0 = LLVM::ConstantOp::create(builder, loc, builder.getI64Type(),
                                        builder.getIndexAttr(0));
    return LLVM::GEPOp::create(builder, loc, LLVM::LLVMPointerType::get(builder.getContext()),
                              global.getType(), globalPtr, ArrayRef<Value>({c0, c0}));
  }
};

} // namespace

//===----------------------------------------------------------------------===//
// Pass
//===----------------------------------------------------------------------===//

namespace {
struct TensoToLLVMLoweringPass
    : public PassWrapper<TensoToLLVMLoweringPass, OperationPass<ModuleOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(TensoToLLVMLoweringPass)

  StringRef getArgument() const override { return "tenso-to-llvm"; }
  StringRef getDescription() const override {
    return "Lower affine/arith/func/memref/scf and remaining tenso.print to LLVM";
  }

  void getDependentDialects(DialectRegistry &registry) const override {
    registry.insert<LLVM::LLVMDialect, scf::SCFDialect, arith::ArithDialect,
                  memref::MemRefDialect, func::FuncDialect>();
  }

  void runOnOperation() final;
};
} // namespace

void TensoToLLVMLoweringPass::runOnOperation() {
  MLIRContext &ctx = getContext();
  ModuleOp module = getOperation();

  // Target: LLVM dialect only.
  LLVMConversionTarget target(ctx);
  target.addLegalOp<ModuleOp>();

  LLVMTypeConverter typeConverter(&ctx);

  RewritePatternSet patterns(&ctx);

  // Transitive lowerings: Affine -> Std/SCF, SCF -> CFG, then to LLVM.
  populateAffineToStdConversionPatterns(patterns);
  populateSCFToControlFlowConversionPatterns(patterns);

  arith::populateArithToLLVMConversionPatterns(typeConverter, patterns);
  populateFinalizeMemRefToLLVMConversionPatterns(typeConverter, patterns);
  cf::populateControlFlowToLLVMConversionPatterns(typeConverter, patterns);
  populateFuncToLLVMConversionPatterns(typeConverter, patterns);

  // Lower the remaining tenso op(s): print.
  patterns.add<PrintOpLowering>(&ctx);

  if (failed(applyFullConversion(module, target, std::move(patterns))))
    signalPassFailure();
}

// Factory
std::unique_ptr<mlir::Pass> tenso::createLowerToLLVMPass() {
  return std::make_unique<TensoToLLVMLoweringPass>();
}
