#include "tenso/AST.h"
#include "llvm/ADT/TypeSwitch.h"
#include "llvm/Support/raw_ostream.h"

using namespace tenso;

namespace {
struct Indent { Indent(int &i) : i(i) { ++i; } ~Indent() { --i; } int &i; };

static void ind(int n) { for (int i=0;i<n;++i) llvm::errs() << "  "; }

static std::string locStr(const Location &L) {
  if (!L.file) return "@<unknown>:0:0";
  return "@" + *L.file + ":" + std::to_string(L.line) + ":" + std::to_string(L.col);
}

class Dumper {
public:
  void dump(ModuleAST &m) {
    ind(level); llvm::errs() << "Module\n";
    Indent s(level);
    for (auto &st : m.getStatements()) dumpStmt(*st);
  }

private:
  void dumpStmt(StmtAST &s) {
    llvm::TypeSwitch<StmtAST *>(&s)
      .Case<AssignStmtAST>([&](auto *a){ dumpAssign(*a); })
      .Case<PrintStmtAST>([&](auto *p){ dumpPrint(*p); })
      .Default([&](StmtAST*){ ind(level); llvm::errs() << "<stmt?>\n"; });
  }

  void dumpAssign(AssignStmtAST &a) {
    ind(level); llvm::errs() << "Assign " << a.getName() << " " << locStr(a.loc()) << "\n";
    Indent s(level);
    dumpExpr(*a.getValue());
  }
  void dumpPrint(PrintStmtAST &p) {
    ind(level); llvm::errs() << "Print " << locStr(p.loc()) << "\n";
    Indent s(level);
    dumpExpr(*p.getValue());
  }

  void dumpExpr(ExprAST &e) {
    llvm::TypeSwitch<ExprAST *>(&e)
      .Case<VarExprAST>([&](auto *v){ ind(level); llvm::errs() << "Var " << v->getName() << " " << locStr(v->loc()) << "\n"; })
      .Case<NumberExprAST>([&](auto *n){ ind(level); llvm::errs() << "Number " << n->getValue() << " " << locStr(n->loc()) << "\n"; })
      .Case<MatrixLiteralExprAST>([&](auto *m){ dumpMatrix(*m); })
      .Case<CallExprAST>([&](auto *c){ dumpCall(*c); })
      .Case<TransposeExprAST>([&](auto *t){ dumpTranspose(*t); })
      .Default([&](ExprAST*){ ind(level); llvm::errs() << "<expr?>\n"; });
  }

  void dumpMatrix(MatrixLiteralExprAST &m) {
    auto &rows = m.getRows();
    size_t r = rows.size();
    size_t c = r ? rows[0].size() : 0;
    ind(level); llvm::errs() << "Matrix " << r << "x" << c << " " << locStr(m.loc()) << "\n";
  }

  void dumpCall(CallExprAST &c) {
    ind(level); llvm::errs() << "Call " << c.getCallee() << " " << locStr(c.loc()) << "\n";
    Indent s(level);
    for (auto &a : c.getArgs()) dumpExpr(*a);
  }

  void dumpTranspose(TransposeExprAST &t) {
    ind(level); llvm::errs() << "Transpose " << locStr(t.loc()) << "\n";
    Indent s(level);
    dumpExpr(*t.getOperand());
  }

  int level = 0;
};
} // namespace

namespace tenso {
void dump(ModuleAST &m) { Dumper().dump(m); }
} // namespace tenso
