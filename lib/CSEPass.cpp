#include "tenso/Dialect.h"
#include "tenso/Passes.h"

#include "mlir/IR/Operation.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Interfaces/SideEffectInterfaces.h"

#include "llvm/ADT/Hashing.h"
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/ADT/STLExtras.h"

using namespace mlir;
using namespace tenso;

namespace {
    struct TensoCSEPass 
        : public PassWrapper<TensoCSEPass, OperationPass<mlir::func::FuncOp>> {
            MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(TensoCSEPass)

            StringRef getArgument() const override { return "tenso-cse"; }
            
            // Simple cse: a = c + d    a = c + d
            //             b = c + d => b = a
            void runOnOperation() override {
                mlir::func::FuncOp f = getOperation();

                auto isCSESafe = [&](Operation &op) -> bool {
                    if (op.getNumResults() != 1)
                        return false;
                    return mlir::isMemoryEffectFree(&op);
                };

                auto computeHash = [&](Operation &op) -> llvm::hash_code {
                    llvm::hash_code h = llvm::hash_value(op.getName().getStringRef());

                    for (Value v : op.getOperands())
                        h = llvm::hash_combine(h, v.getAsOpaquePointer());
                    
                    for (NamedAttribute na : op.getAttrs()) {
                        h = llvm::hash_combine(h, na.getName().getAsOpaquePointer());
                        h = llvm::hash_combine(h, na.getValue().getAsOpaquePointer());
                    }

                    return h;
                };

                auto isSameExpr = [&](Operation &a, Operation &b) -> bool {
                    if (a.getName() != b.getName())
                        return false;
                    if (a.getNumOperands() != b.getNumOperands())
                        return false;
                    if (a.getNumResults() != b.getNumResults())
                        return false;

                    for (unsigned i = 0; i < a.getNumOperands(); ++i)
                        if (a.getOperand(i) != b.getOperand(i))
                            return false;

                    // Attribute equality (order-independent via lookup).
                    if (a.getAttrs().size() != b.getAttrs().size())
                        return false;
                    for (mlir::NamedAttribute na : a.getAttrs()) {
                        mlir::Attribute other = b.getAttr(na.getName());
                        if (!other || other != na.getValue())
                            return false;
                    }

                    return true; 
                };

                for (mlir::Block &block : f) {
                    // Hash -> list of prior ops with that hash (to handle collisions).
                    llvm::DenseMap<llvm::hash_code, llvm::SmallVector<mlir::Operation *, 4>>
                        buckets;

                    // We may erase ops, so iterate with early_inc_range.
                    for (mlir::Operation &op : llvm::make_early_inc_range(block)) {
                        if (!isCSESafe(op))
                            continue;

                        llvm::hash_code h = computeHash(op);
                        auto &cands = buckets[h];

                        mlir::Operation *match = nullptr;
                        for (mlir::Operation *cand : cands) {
                            if (cand && isSameExpr(*cand, op)) {
                            match = cand;
                            break;
                            }
                        }

                        if (!match) {
                            // First time seeing this expression in this block.
                            cands.push_back(&op);
                            continue;
                        }

                        // Replace: b = expr  ==>  b = a (reuse earlier result)
                        op.getResult(0).replaceAllUsesWith(match->getResult(0));
                        op.erase();
                    }

                }
            }
};

} //namespace

namespace tenso {

std::unique_ptr<mlir::Pass> createCSEPass() {
    return std::make_unique<TensoCSEPass>();
}

} // namespace tenso