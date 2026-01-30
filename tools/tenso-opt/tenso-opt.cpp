#include "mlir/InitAllDialects.h"
#include "mlir/InitAllExtensions.h"
#include "mlir/InitAllPasses.h"
#include "mlir/Tools/mlir-opt/MlirOptMain.h"
#include "mlir/IR/DialectRegistry.h"

#include "tenso/Dialect.h"
#include "tenso/Passes.h"


int main(int argc, char **argv) {
  mlir::DialectRegistry registry;

  // Register all upstream MLIR dialects/extensions/passes (optional but common).
  registerAllDialects(registry);
  registerAllExtensions(registry);
  tenso::registerTensoPasses();
  mlir::registerAllPasses();

  // Register your dialect.
  registry.insert<tenso::TensoDialect>();

  return mlir::asMainReturnCode(
      mlir::MlirOptMain(argc, argv, "Tenso optimizer\n", registry));
}
