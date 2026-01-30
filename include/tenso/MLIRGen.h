#ifndef TENSO_MLIRGEN_H
#define TENSO_MLIRGEN_H

#include "mlir/IR/OwningOpRef.h"

namespace mlir {
class MLIRContext;
class ModuleOp;
} // namespace mlir

namespace tenso {
class ModuleAST;

mlir::OwningOpRef<mlir::ModuleOp> mlirGen(mlir::MLIRContext &context,
                                         ModuleAST &moduleAST);

} // namespace tenso

#endif // TENSO_MLIRGEN_H
