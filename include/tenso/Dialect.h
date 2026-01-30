#include "mlir/Bytecode/BytecodeOpInterface.h"
#include "mlir/IR/Dialect.h"
#include "mlir/IR/SymbolTable.h"
#include "mlir/Interfaces/CallInterfaces.h"
#include "mlir/Interfaces/FunctionInterfaces.h"
#include "mlir/Interfaces/SideEffectInterfaces.h"
#include "tenso/ShapeInferenceInterface.h"

/// Include the auto-generated header file containing the declaration of the tenso
/// dialect.
#include "tenso/Dialect.h.inc"

/// Include the auto-generated header file containing the declarations of the
/// tenso operations.
#define GET_OP_CLASSES
#include "tenso/Ops.h.inc"