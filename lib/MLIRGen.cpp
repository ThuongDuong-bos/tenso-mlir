#include "tenso/MLIRGen.h"
#include "tenso/AST.h"

#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/IR/Builders.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/IR/Diagnostics.h"
#include "mlir/IR/MLIRContext.h"
#include "mlir/IR/Operation.h"
#include "mlir/IR/OperationSupport.h"
#include "mlir/IR/Verifier.h"

#include "llvm/ADT/ScopedHashTable.h"
#include "llvm/ADT/StringRef.h"

using llvm::StringRef;

namespace {

class MLIRGenImpl {
public:
  MLIRGenImpl(mlir::MLIRContext &ctx) : builder(&ctx) {}

  mlir::OwningOpRef<mlir::ModuleOp> run(tenso::ModuleAST &ast) {
    llvm::ScopedHashTableScope<llvm::StringRef, mlir::Value> moduleScope(symtab);
    module = mlir::ModuleOp::create(builder.getUnknownLoc());

    // Put script into func.func @main() { ... }
    builder.setInsertionPointToEnd(module.getBody());
    auto mainType = builder.getFunctionType({}, {});
    auto mainFunc = mlir::func::FuncOp::create(builder.getUnknownLoc(), "main", mainType);
    module.push_back(mainFunc);

    auto *entry = mainFunc.addEntryBlock();
    builder.setInsertionPointToStart(entry);

    for (auto &st : ast.getStatements()) {
      if (mlir::failed(genStmt(*st)))
        return nullptr;
    }

    mlir::func::ReturnOp::create(builder, builder.getUnknownLoc());

    if (mlir::failed(mlir::verify(module))) {
      module.emitError("module verification error");
      return nullptr;
    }
    return mlir::OwningOpRef<mlir::ModuleOp>(module);
  }

private:
  mlir::ModuleOp module;
  mlir::OpBuilder builder;
  llvm::ScopedHashTable<StringRef, mlir::Value> symtab;

  mlir::Location loc(const tenso::Location &L) {
    if (!L.file) return builder.getUnknownLoc();
    return mlir::FileLineColLoc::get(builder.getStringAttr(*L.file), L.line, L.col);
  }

  // make an op with 1 result
  mlir::Value op1(mlir::Location where, StringRef name, mlir::Type resTy,
                 llvm::ArrayRef<mlir::Value> operands,
                 llvm::ArrayRef<mlir::NamedAttribute> attrs = {}) {
    mlir::OperationState st(where, name);
    st.addOperands(operands);
    st.addTypes(resTy);
    st.addAttributes(attrs);
    auto *op = builder.create(st);
    return op->getResult(0);
  }

  // make an op with 0 result
  void op0(mlir::Location where, StringRef name,
           llvm::ArrayRef<mlir::Value> operands,
           llvm::ArrayRef<mlir::NamedAttribute> attrs = {}) {
    mlir::OperationState st(where, name);
    st.addOperands(operands);
    st.addAttributes(attrs);
    builder.create(st);
  }

  mlir::RankedTensorType tensorType(int64_t r, int64_t c) {
    return mlir::RankedTensorType::get({r, c}, builder.getF64Type());
  }

  // Return a type like `ty` but with dynamic shape.
  mlir::Type dynLike(mlir::Type ty) {
  if (auto rt = llvm::dyn_cast<mlir::RankedTensorType>(ty)) {
    llvm::SmallVector<int64_t, 4> shape(
        rt.getRank(), mlir::ShapedType::kDynamic);
    return mlir::RankedTensorType::get(shape, rt.getElementType());
  }
  return ty;
}


  mlir::Value lookup(StringRef n, mlir::Location where) {
    if (auto v = symtab.lookup(n)) return v;
    mlir::emitError(where) << "unknown variable '" << n << "'";
    return nullptr;
  }

  mlir::LogicalResult declare(StringRef n, mlir::Value v, mlir::Location where) {
    if (symtab.count(n)) {
      mlir::emitError(where) << "redefinition of '" << n << "'";
      return mlir::failure();
    }
    symtab.insert(n, v);
    return mlir::success();
  }

  mlir::LogicalResult genStmt(tenso::StmtAST &s) {
    using namespace tenso;
    switch (s.getKind()) {
    case StmtAST::Stmt_Assign: {
      auto &a = static_cast<AssignStmtAST &>(s);
      auto v = genExpr(*a.getValue());
      if (!v) return mlir::failure();
      return declare(a.getName(), v, loc(a.loc()));
    }
    case StmtAST::Stmt_Print: {
      auto &p = static_cast<PrintStmtAST &>(s);
      auto v = genExpr(*p.getValue());
      if (!v) return mlir::failure();
      op0(loc(p.loc()), "tenso.print", {v});
      return mlir::success();
    }
    }
    return mlir::failure();
  }

  mlir::Value genExpr(tenso::ExprAST &e) {
    using namespace tenso;
    switch (e.getKind()) {
    case ExprAST::Expr_Var: {
      auto &v = static_cast<VarExprAST &>(e);
      return lookup(v.getName(), loc(v.loc()));
    }
    case ExprAST::Expr_Number: {
      mlir::emitError(loc(e.loc())) << "scalar numbers not supported in this tutorial";
      return nullptr;
    }
    case ExprAST::Expr_Matrix: {
      auto &m = static_cast<MatrixLiteralExprAST &>(e);
      auto &rows = m.getRows();
      int64_t r = (int64_t)rows.size();
      int64_t c = r ? (int64_t)rows[0].size() : 0;

      std::vector<double> flat;
      flat.reserve((size_t)(r * c));
      for (auto &row : rows)
        for (double x : row)
          flat.push_back(x);

      auto dataTy = tensorType(r, c);
      auto attr = mlir::DenseElementsAttr::get(dataTy, llvm::ArrayRef(flat));
      auto named = builder.getNamedAttr("value", attr);

      return op1(loc(m.loc()), "tenso.constant", dataTy, {}, {named});
    }
    case ExprAST::Expr_Transpose: {
      auto &t = static_cast<TransposeExprAST &>(e);
      auto in = genExpr(*t.getOperand());
      if (!in) return nullptr;
      return op1(loc(t.loc()), "tenso.transpose", dynLike(in.getType()), {in});
    }
    case ExprAST::Expr_Call: {
      auto &c = static_cast<CallExprAST &>(e);
      llvm::SmallVector<mlir::Value, 4> args;
      for (auto &a : c.getArgs()) {
        auto v = genExpr(*a);
        if (!v) return nullptr;
        args.push_back(v);
      }

      auto callee = c.getCallee();
      if (callee == "add" || callee == "mul" || callee == "dot") {
        std::string opName = "tenso.";
        opName += callee.str();
        return op1(loc(c.loc()), opName, dynLike(args[0].getType()), args);
      }

      mlir::emitError(loc(c.loc())) << "unknown call '" << callee << "'";
      return nullptr;
    }
    case ExprAST::Expr_Binary: {
      auto &b = static_cast<BinaryExprAST &>(e);

      auto lhs = genExpr(*b.getLHS());
      if (!lhs) return nullptr;

      auto rhs = genExpr(*b.getRHS());
      if (!rhs) return nullptr;

      std::string opName;
      switch (b.getOp()) {
      case '+':
        opName = "tenso.add";
        break;
      case '*':
        opName = "tenso.mul";
        break;
      case '.':
        opName = "tenso.dot";
        break;
      default:
        mlir::emitError(loc(b.loc()))
            << "unsupported binary operator '" << b.getOp() << "'";
        return nullptr;
      }

      return op1(
          loc(b.loc()),
          opName,
          dynLike(lhs.getType()),
          {lhs, rhs});
    }

    }
    mlir::emitError(loc(e.loc())) << "unhandled expr";
    return nullptr;
  }
};

} // namespace

namespace tenso {
mlir::OwningOpRef<mlir::ModuleOp> mlirGen(mlir::MLIRContext &context,
                                         ModuleAST &moduleAST) {
  return MLIRGenImpl(context).run(moduleAST);
}
} // namespace tenso
