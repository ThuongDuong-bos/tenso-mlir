//===- ShapeInferencePass.cpp - Tenso Shape Inference ---------------------===//
//
// This pass performs **intra-procedural** shape inference for the Tenso dialect.
// It is modeled after the Toy tutorial's ShapeInferencePass.
//
// Algorithm (worklist):
//  1) Collect ops whose result types are not fully inferred (dynamic/unranked).
//  2) Repeatedly pick an op whose operands are "ready" (ranked tensors).
//  3) If the op implements the Tenso shape inference interface, call inferShapes().
//  4) Fail if we can't make progress.
//
// NOTE:
// - This pass does not hardcode specific op names. Ops opt-in by implementing
//   the interface in ODS and providing inferShapes() in C++.
// - If you changed your MLIRGen to emit *unranked* results (tensor<*xf64>),
//   this pass can still work, but inference may require more checks in op code.
//   Ranked dynamic dims (tensor<?x?xf64>) is usually easier than unranked.
//
//===----------------------------------------------------------------------===//

#include "mlir/IR/BuiltinTypes.h"
#include "mlir/IR/Operation.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Support/LLVM.h"
#include "mlir/Support/TypeID.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"

#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/SmallPtrSet.h"
#include "llvm/Support/Casting.h"
#include "llvm/Support/raw_ostream.h"

#include <memory>

#include "tenso/Dialect.h"                  
#include "tenso/ShapeInferenceInterface.h"  

#define DEBUG_TYPE "tenso-shape-inference"
#include "llvm/Support/Debug.h"

using namespace mlir;
using namespace tenso;

#include "tenso/ShapeInferenceOpInterfaces.cpp.inc"


namespace {
static bool allOperandsReady(Operation *op) {
  return llvm::all_of(op->getOperandTypes(), [](Type operandType) {
    // Treat any ranked tensor as "ready" (even if it has dynamic dims).
    return llvm::isa<RankedTensorType>(operandType);
  });
}

/// We therefore treat an op as "needing inference" if it has any result that is:
///   - not ranked, OR
///   - ranked but not static shape (has dynamic dims)
static bool needsInference(Operation *op) {
  return llvm::any_of(op->getResultTypes(), [](Type resultType) {
    auto ranked = llvm::dyn_cast<RankedTensorType>(resultType);
    if (!ranked)
      return true; // unranked or non-tensor shaped types
    // ranked tensor: still needs inference if it has dynamic dims
    return !ranked.hasStaticShape();
  });
}

/// TensoShapeInferencePass: run on func.func (or on your tenso function op if
/// you have one; most external projects use func.func).
struct TensoShapeInferencePass
    : public PassWrapper<TensoShapeInferencePass, OperationPass<mlir::func::FuncOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(TensoShapeInferencePass)

  StringRef getArgument() const override { return "tenso-shape-inference"; }
  StringRef getDescription() const override {
    return "Infer missing tensor shapes for tenso operations within a function";
  }

  void runOnOperation() override {
    mlir::func::FuncOp f = getOperation();

    // 1) Build worklist of ops that have results needing inference.
    llvm::SmallPtrSet<Operation *, 32> worklist;
    f.walk([&](Operation *op) {
      if (needsInference(op))
        worklist.insert(op);
    });

    // 2) Worklist iteration until fixpoint / no progress.
    while (!worklist.empty()) {
      auto it = llvm::find_if(worklist, allOperandsReady);
      if (it == worklist.end())
        break; // no operation is ready -> stuck

      Operation *op = *it;
      worklist.erase(op);

      // 3) Ask op to infer shapes via the interface (no hardcoded op names).
      if (auto shapeOp = dyn_cast<ShapeInference>(op)) {
        shapeOp.inferShapes();

        // Add users of results back to worklist if they need inference.
        for (Value res : op->getResults()) {
          for (Operation *user : res.getUsers()) {
            if (needsInference(user))
              worklist.insert(user);
          }
        }

      } else {
        op->emitError("needs shape inference but does not implement "
                      "ShapeInference interface");
        return signalPassFailure();
      }
    }

    // 4) If still not empty, inference failed.
    if (!worklist.empty()) {
      f.emitError("tenso shape inference failed: ")
          << worklist.size() << " ops could not be inferred";
      signalPassFailure();
    }
  }
};

} // namespace

namespace tenso {

std::unique_ptr<mlir::Pass> createShapeInferencePass() {
  return std::make_unique<TensoShapeInferencePass>();
}

} // namespace tenso
