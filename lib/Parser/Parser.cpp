#include "tenso/Parser.h"
#include "llvm/Support/raw_ostream.h"
#include <optional>

using namespace tenso;

void Parser::skipNewlines() {
  while (lexer.getCurToken() == tok_newline)
    lexer.getNextToken();
}

bool Parser::expectAndConsume(Token tok, const char *msg) {
  if (lexer.getCurToken() != tok) {
    auto L = lexer.getLastLocation();
    llvm::errs() << "Parse error: " << msg << " at "
                 << (L.file ? *L.file : "<unknown>")
                 << ":" << L.line << ":" << L.col << "\n";
    return false;
  }
  lexer.getNextToken();
  return true;
}

std::unique_ptr<ModuleAST> Parser::parseModule() {
  auto mod = std::make_unique<ModuleAST>();
  skipNewlines();

  while (lexer.getCurToken() != tok_eof) {
    auto st = parseStmt();
    if (!st) return nullptr;
    mod->add(std::move(st));
    skipNewlines();
  }
  return mod;
}

StmtASTPtr Parser::parseStmt() {
  // print '(' expr ')'
  if (lexer.getCurToken() == tok_print) {
    Location loc = lexer.getLastLocation();
    lexer.getNextToken(); // eat print

    if (!expectAndConsume(Token('('), "expected '(' after print"))
      return nullptr;

    auto v = parseExpr();
    if (!v) return nullptr;

    if (!expectAndConsume(Token(')'), "expected ')' after print(expr)"))
      return nullptr;

    if (lexer.getCurToken() == tok_newline)
      lexer.getNextToken();

    return std::make_unique<PrintStmtAST>(loc, std::move(v));
  }

  // IDENT '=' expr
  if (lexer.getCurToken() == tok_identifier) {
    Location loc = lexer.getLastLocation();
    std::string name = lexer.getId().str();
    lexer.getNextToken(); // eat ident

    if (!expectAndConsume(Token('='), "expected '=' after identifier"))
      return nullptr;

    auto v = parseExpr();
    if (!v) return nullptr;

    if (lexer.getCurToken() == tok_newline)
      lexer.getNextToken();

    return std::make_unique<AssignStmtAST>(loc, name, std::move(v));
  }

  auto L = lexer.getLastLocation();
  llvm::errs() << "Parse error: expected statement at "
               << (L.file ? *L.file : "<unknown>")
               << ":" << L.line << ":" << L.col << "\n";
  return nullptr;
}

ExprASTPtr Parser::parsePostfixExpr() {
  auto base = parsePrimary();
  if (!base)
    return nullptr;
  return parsePostfix(std::move(base));
}


// expr := postfixExpr (('+' postfixExpr)*)   (left associative)
ExprASTPtr Parser::parseExpr() {
  auto lhs = parsePostfixExpr();
  if (!lhs) return nullptr;

  while (lexer.getCurToken() == Token('+') ||
         lexer.getCurToken() == Token('*')) {
    Location opLoc = lexer.getLastLocation();
    char op = static_cast<char>(lexer.getCurToken()); // '+' or '*'
    lexer.getNextToken(); // eat op

    auto rhs = parsePostfixExpr();
    if (!rhs) return nullptr;

    lhs = std::make_unique<BinaryExprAST>(opLoc, op,
                                          std::move(lhs),
                                          std::move(rhs));
  }

  return lhs;
}


ExprASTPtr Parser::parsePrimary() {
  switch (lexer.getCurToken()) {
  case tok_identifier:
    return parseIdentifierOrCall();
  case tok_number: {
    Location loc = lexer.getLastLocation();
    double v = lexer.getValue();
    lexer.getNextToken();
    return std::make_unique<NumberExprAST>(loc, v);
  }
  case Token('['):
    return parseMatrixLiteral();
  default: {
    auto L = lexer.getLastLocation();
    llvm::errs() << "Parse error: expected expression at "
                 << (L.file ? *L.file : "<unknown>")
                 << ":" << L.line << ":" << L.col << "\n";
    return nullptr;
  }
  }
}

ExprASTPtr Parser::parseIdentifierOrCall() {
  Location loc = lexer.getLastLocation();
  std::string name = lexer.getId().str();
  lexer.getNextToken(); // eat ident

  if (lexer.getCurToken() == Token('(')) {
    lexer.getNextToken(); // eat '('
    auto args = parseArgList();
    if (!expectAndConsume(Token(')'), "expected ')' to close call"))
      return nullptr;
    return std::make_unique<CallExprAST>(loc, name, std::move(args));
  }

  return std::make_unique<VarExprAST>(loc, name);
}

std::vector<ExprASTPtr> Parser::parseArgList() {
  std::vector<ExprASTPtr> args;
  if (lexer.getCurToken() == Token(')'))
    return args; // empty

  while (true) {
    auto a = parseExpr();
    if (!a) return {};
    args.push_back(std::move(a));

    if (lexer.getCurToken() == Token(',')) {
      lexer.getNextToken();
      continue;
    }
    break;
  }
  return args;
}

ExprASTPtr Parser::parsePostfix(ExprASTPtr base) {
  while (lexer.getCurToken() == Token('.')) {
    Location loc = lexer.getLastLocation();
    lexer.getNextToken(); // eat '.'

    if (lexer.getCurToken() != tok_identifier || lexer.getId() != "T") {
      auto L = lexer.getLastLocation();
      llvm::errs() << "Parse error: expected 'T' after '.' at "
                   << (L.file ? *L.file : "<unknown>")
                   << ":" << L.line << ":" << L.col << "\n";
      return nullptr;
    }

    lexer.getNextToken(); // eat T
    base = std::make_unique<TransposeExprAST>(loc, std::move(base));
  }
  return base;
}

ExprASTPtr Parser::parseMatrixLiteral() {
  Location loc = lexer.getLastLocation();
  if (!expectAndConsume(Token('['), "expected '[' to start matrix"))
    return nullptr;

  auto parseRow = [&]() -> std::optional<std::vector<double>> {
    if (!expectAndConsume(Token('['), "expected '[' to start row"))
      return std::nullopt;

    std::vector<double> row;
    if (lexer.getCurToken() != tok_number) {
      auto L = lexer.getLastLocation();
      llvm::errs() << "Parse error: expected number in row at "
                   << (L.file ? *L.file : "<unknown>")
                   << ":" << L.line << ":" << L.col << "\n";
      return std::nullopt;
    }

    while (true) {
      if (lexer.getCurToken() != tok_number) return std::nullopt;
      row.push_back(lexer.getValue());
      lexer.getNextToken();

      if (lexer.getCurToken() == Token(',')) {
        lexer.getNextToken();
        continue;
      }
      break;
    }

    if (!expectAndConsume(Token(']'), "expected ']' to end row"))
      return std::nullopt;
    return row;
  };

  std::vector<std::vector<double>> rows;

  auto first = parseRow();
  if (!first) return nullptr;
  rows.push_back(std::move(*first));

  while (lexer.getCurToken() == Token(',')) {
    lexer.getNextToken();
    auto r = parseRow();
    if (!r) return nullptr;
    rows.push_back(std::move(*r));
  }

  if (!expectAndConsume(Token(']'), "expected ']' to end matrix"))
    return nullptr;

  // ragged check
  size_t cols = rows[0].size();
  for (size_t i = 1; i < rows.size(); ++i) {
    if (rows[i].size() != cols) {
      auto L = lexer.getLastLocation();
      llvm::errs() << "Parse error: ragged matrix at "
                   << (L.file ? *L.file : "<unknown>")
                   << ":" << L.line << ":" << L.col << "\n";
      return nullptr;
    }
  }

  return std::make_unique<MatrixLiteralExprAST>(loc, std::move(rows));
}
