#ifndef TENSO_AST_H
#define TENSO_AST_H

#include "tenso/Lexer.h"
#include "llvm/ADT/ArrayRef.h"
#include "llvm/ADT/StringRef.h"
#include <memory>
#include <string>
#include <utility>
#include <vector>

namespace tenso {

// ===== Expressions =====

class ExprAST {
public:
  enum ExprKind { Expr_Var, Expr_Number, Expr_Matrix, Expr_Call, Expr_Transpose, Expr_Binary };

  ExprAST(ExprKind kind, Location loc) : kind(kind), location(std::move(loc)) {}
  virtual ~ExprAST() = default;

  ExprKind getKind() const { return kind; }
  const Location &loc() const { return location; }

private:
  ExprKind kind;
  Location location;
};

using ExprASTPtr = std::unique_ptr<ExprAST>;

class VarExprAST : public ExprAST {
public:
  VarExprAST(Location loc, llvm::StringRef name)
      : ExprAST(Expr_Var, std::move(loc)), name(name) {}
  llvm::StringRef getName() const { return name; }
  static bool classof(const ExprAST *e) { return e->getKind() == Expr_Var; }

private:
  std::string name;
};

class NumberExprAST : public ExprAST {
public:
  NumberExprAST(Location loc, double value)
      : ExprAST(Expr_Number, std::move(loc)), value(value) {}
  double getValue() const { return value; }
  static bool classof(const ExprAST *e) { return e->getKind() == Expr_Number; }

private:
  double value;
};

class MatrixLiteralExprAST : public ExprAST {
public:
  MatrixLiteralExprAST(Location loc, std::vector<std::vector<double>> rows)
      : ExprAST(Expr_Matrix, std::move(loc)), rows(std::move(rows)) {}
  const std::vector<std::vector<double>> &getRows() const { return rows; }
  static bool classof(const ExprAST *e) { return e->getKind() == Expr_Matrix; }

private:
  std::vector<std::vector<double>> rows;
};

class CallExprAST : public ExprAST {
public:
  CallExprAST(Location loc, llvm::StringRef callee, std::vector<ExprASTPtr> args)
      : ExprAST(Expr_Call, std::move(loc)), callee(callee), args(std::move(args)) {}

  llvm::StringRef getCallee() const { return callee; }
  llvm::ArrayRef<ExprASTPtr> getArgs() const { return args; }
  static bool classof(const ExprAST *e) { return e->getKind() == Expr_Call; }

private:
  std::string callee;
  std::vector<ExprASTPtr> args;
};

class TransposeExprAST : public ExprAST {
public:
  TransposeExprAST(Location loc, ExprASTPtr operand)
      : ExprAST(Expr_Transpose, std::move(loc)), operand(std::move(operand)) {}
  ExprAST *getOperand() const { return operand.get(); }
  static bool classof(const ExprAST *e) { return e->getKind() == Expr_Transpose; }

private:
  ExprASTPtr operand;
};

class BinaryExprAST : public ExprAST {
public:
  BinaryExprAST(Location loc, char op, ExprASTPtr lhs, ExprASTPtr rhs)
      : ExprAST(Expr_Binary, std::move(loc)),
        op(op),
        lhs(std::move(lhs)),
        rhs(std::move(rhs)) {}

  char getOp() const { return op; }
  ExprAST *getLHS() const { return lhs.get(); }
  ExprAST *getRHS() const { return rhs.get(); }

  static bool classof(const ExprAST *e) { return e->getKind() == Expr_Binary; }

private:
  char op;
  ExprASTPtr lhs;
  ExprASTPtr rhs;
};


// ===== Statements =====

class StmtAST {
public:
  enum StmtKind { Stmt_Assign, Stmt_Print };

  StmtAST(StmtKind kind, Location loc) : kind(kind), location(std::move(loc)) {}
  virtual ~StmtAST() = default;

  StmtKind getKind() const { return kind; }
  const Location &loc() const { return location; }

private:
  StmtKind kind;
  Location location;
};

using StmtASTPtr = std::unique_ptr<StmtAST>;

class AssignStmtAST : public StmtAST {
public:
  AssignStmtAST(Location loc, llvm::StringRef name, ExprASTPtr value)
      : StmtAST(Stmt_Assign, std::move(loc)), name(name), value(std::move(value)) {}

  llvm::StringRef getName() const { return name; }
  ExprAST *getValue() const { return value.get(); }
  static bool classof(const StmtAST *s) { return s->getKind() == Stmt_Assign; }

private:
  std::string name;
  ExprASTPtr value;
};

class PrintStmtAST : public StmtAST {
public:
  PrintStmtAST(Location loc, ExprASTPtr value)
      : StmtAST(Stmt_Print, std::move(loc)), value(std::move(value)) {}

  ExprAST *getValue() const { return value.get(); }
  static bool classof(const StmtAST *s) { return s->getKind() == Stmt_Print; }

private:
  ExprASTPtr value;
};

// ===== Module =====

class ModuleAST {
public:
  void add(StmtASTPtr stmt) { stmts.push_back(std::move(stmt)); }
  llvm::ArrayRef<StmtASTPtr> getStatements() const { return stmts; }

private:
  std::vector<StmtASTPtr> stmts;
};

void dump(ModuleAST &);

} // namespace tenso

#endif // TENSO_AST_H
