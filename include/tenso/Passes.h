#ifndef TENSO_PASSES_H
#define TENSO_PASSES_H

#include <memory>

namespace mlir { class Pass; }

namespace tenso {
std::unique_ptr<mlir::Pass> createShapeInferencePass();
/// Create a pass for lowering to operations in the `Affine` and `Std` dialects,
/// for a subset of the Toy IR (e.g. matmul).
std::unique_ptr<mlir::Pass> createLowerToAffinePass();
std::unique_ptr<mlir::Pass> createLowerToLLVMPass();
std::unique_ptr<mlir::Pass> createCSEPass();
void registerTensoPasses();
}
#endif // TENSO_PASSES_H
