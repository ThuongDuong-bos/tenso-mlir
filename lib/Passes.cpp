#include "tenso/Passes.h"
#include "mlir/Pass/Pass.h"

namespace tenso {
std::unique_ptr<mlir::Pass> createShapeInferencePass();
std::unique_ptr<mlir::Pass> createLowerToAffinePass();
std::unique_ptr<mlir::Pass> createLowerToLLVMPass();
std::unique_ptr<mlir::Pass> createCSEPass();
}

void tenso::registerTensoPasses() {
  mlir::registerPass([]() -> std::unique_ptr<mlir::Pass> {
    return tenso::createShapeInferencePass();
  });
  mlir::registerPass([]() -> std::unique_ptr<mlir::Pass> {
    return tenso::createLowerToAffinePass();
  });
  mlir::registerPass([]() -> std::unique_ptr<mlir::Pass> {
    return tenso::createLowerToLLVMPass();
  });
  mlir::registerPass([]() -> std::unique_ptr<mlir::Pass> {
    return tenso::createCSEPass();
  });
}
