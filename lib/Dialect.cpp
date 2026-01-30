#include "tenso/Dialect.h"

#include "mlir/IR/Operation.h"
#include "mlir/IR/OpImplementation.h"

#define DEBUG_TYPE "tenso-shape-inference"  
#include "llvm/Support/Debug.h"

using namespace mlir;
using namespace tenso;

#include "tenso/Dialect.cpp.inc"

//===----------------------------------------------------------------------===//
// TensoDialect
//===----------------------------------------------------------------------===//

/// Dialect initialization, the instance will be owned by the context. This is
/// the point of registration of types and operations for the dialect.
void TensoDialect::initialize() {
    addOperations<
    #define GET_OP_LIST
    #include "tenso/Ops.cpp.inc"
    >();
}

void AddOp::inferShapes() {
  auto lhsTy = llvm::dyn_cast<mlir::RankedTensorType>(getLhs().getType());
  auto rhsTy = llvm::dyn_cast<mlir::RankedTensorType>(getRhs().getType());

  auto outTy = mlir::RankedTensorType::get(lhsTy.getShape(), lhsTy.getElementType());
  getResult().setType(outTy);
}

void MulOp::inferShapes() {
  auto lhsTy = llvm::dyn_cast<RankedTensorType>(getLhs().getType());
  auto rhsTy = llvm::dyn_cast<RankedTensorType>(getRhs().getType());

  // Shape inference only applies to ranked tensors.
  if (!lhsTy || !rhsTy)
    return;

  // Matmul requires rank-2 tensors.
  if (lhsTy.getRank() != 2 || rhsTy.getRank() != 2)
    return;

  // lhs: (m x k), rhs: (k x n)
  int64_t m = lhsTy.getDimSize(0);
  int64_t k1 = lhsTy.getDimSize(1);
  int64_t k2 = rhsTy.getDimSize(0);
  int64_t n = rhsTy.getDimSize(1);

  // Inner dimensions must match.
  if (k1 != k2)
    return;

  // Result is (m x n)
  auto outTy =
      RankedTensorType::get({m, n}, lhsTy.getElementType());
  getResult().setType(outTy);
}


void DotOp::inferShapes() {
  auto lhsTy = llvm::dyn_cast<mlir::RankedTensorType>(getLhs().getType());
  auto rhsTy = llvm::dyn_cast<mlir::RankedTensorType>(getRhs().getType());

  auto outTy = mlir::RankedTensorType::get({}, lhsTy.getElementType()); // tensor<f64>
  getResult().setType(outTy);
}

void TransposeOp::inferShapes() {
  auto inTy = llvm::dyn_cast<mlir::RankedTensorType>(getInput().getType());

  int64_t m = inTy.getDimSize(0);
  int64_t n = inTy.getDimSize(1);

  auto outTy = mlir::RankedTensorType::get({n, m}, inTy.getElementType());
  getResult().setType(outTy);
}


#define GET_OP_CLASSES
#include "tenso/Ops.cpp.inc"