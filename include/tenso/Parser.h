#ifndef TENSO_PARSER_H
#define TENSO_PARSER_H

#include "tenso/AST.h"
#include "tenso/Lexer.h"
#include <memory>
#include <vector>

namespace tenso {

class Parser {
public:
  explicit Parser(Lexer &lexer) : lexer(lexer) { lexer.getNextToken(); }
  std::unique_ptr<ModuleAST> parseModule();

private:
  StmtASTPtr parseStmt();

  ExprASTPtr parseExpr();
  ExprASTPtr parsePrimary();
  ExprASTPtr parseIdentifierOrCall();
  ExprASTPtr parseMatrixLiteral();
  ExprASTPtr parsePostfix(ExprASTPtr base);
  ExprASTPtr parsePostfixExpr();

  std::vector<ExprASTPtr> parseArgList();

  void skipNewlines();
  bool expectAndConsume(Token tok, const char *msg);

  Lexer &lexer;
};

} // namespace tenso

#endif // TENSO_PARSER_H
