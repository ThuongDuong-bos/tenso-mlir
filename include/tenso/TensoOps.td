#ifndef TENSO_OPS
#define TENSO_OPS

include "mlir/IR/OpBase.td"
include "mlir/Interfaces/SideEffectInterfaces.td"

include "ShapeInferenceInterface.td"

def Tenso_Dialect : Dialect {
    let name = "tenso";
    let cppNamespace = "::tenso";
}

//Base class for operations
class Tenso_Op<string mnemonic, list<Trait> traits=[]> :
    Op<Tenso_Dialect, mnemonic, traits>;

//===----------------------------------------------------------------------===//
// Ops Declarative
//===----------------------------------------------------------------------===//
def ConstantOp : Tenso_Op<"constant", [Pure]> {
    let arguments = (ins F64ElementsAttr:$value);
    let results = (outs F64Tensor);
}

def MulOp : Tenso_Op<"mul", [Pure, DeclareOpInterfaceMethods<ShapeInferenceOpInterface>]> {
    let arguments = (ins F64Tensor:$lhs, F64Tensor:$rhs);
    let results = (outs F64Tensor);
}

def AddOp : Tenso_Op<"add", [Pure, DeclareOpInterfaceMethods<ShapeInferenceOpInterface>]> {
    let arguments = (ins F64Tensor:$lhs, F64Tensor:$rhs);
    let results = (outs F64Tensor);
}

def DotOp : Tenso_Op<"dot", [Pure, DeclareOpInterfaceMethods<ShapeInferenceOpInterface>]> {
    let arguments = (ins F64Tensor:$lhs, F64Tensor:$rhs);
    let results = (outs F64Tensor);
}

def TransposeOp : Tenso_Op<"transpose", [Pure, DeclareOpInterfaceMethods<ShapeInferenceOpInterface>]> {
    let arguments = (ins F64Tensor:$input);
    let results = (outs F64Tensor);

    let hasCanonicalizer = 1;
}

def PrintOp : Tenso_Op<"print"> {
    let arguments = (ins AnyTypeOf<[F64Tensor, F64MemRef]>:$input);
}

#endif

