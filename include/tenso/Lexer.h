#ifndef TENSO_LEXER_H
#define TENSO_LEXER_H

#include "llvm/ADT/StringRef.h"
#include <cassert>
#include <cctype>
#include <cstdlib>
#include <memory>
#include <string>

namespace tenso {

struct Location {
  std::shared_ptr<std::string> file;
  int line = 0;
  int col = 0;
};

enum Token : int {
  tok_eof = -1,
  tok_identifier = -2,
  tok_number = -3,
  tok_print = -4,
  tok_newline = -5,
};

class Lexer {
public:
  Lexer(std::string filename)
      : lastLocation({std::make_shared<std::string>(std::move(filename)), 0, 0}) {}
  virtual ~Lexer() = default;

  Token getCurToken() const { return curTok; }
  Token getNextToken() { return curTok = getTok(); }

  llvm::StringRef getId() const {
    assert(curTok == tok_identifier);
    return identifierStr;
  }
  double getValue() const {
    assert(curTok == tok_number);
    return numVal;
  }
  Location getLastLocation() const { return lastLocation; }

private:
  virtual llvm::StringRef readNextLine() = 0;

  int getNextChar() {
    if (curLineBuffer.empty())
      return EOF;
    ++curCol;
    int ch = curLineBuffer.front();
    curLineBuffer = curLineBuffer.drop_front();
    if (curLineBuffer.empty())
      curLineBuffer = readNextLine();
    if (ch == '\n') {
      ++curLineNum;
      curCol = 0;
    }
    return ch;
  }

  Token getTok() {
    // Skip spaces and tabs, but NOT newlines.
    while (lastChar == ' ' || lastChar == '\t' || lastChar == '\r')
      lastChar = Token(getNextChar());

    lastLocation.line = curLineNum;
    lastLocation.col = curCol;

    if (lastChar == '\n') {
      lastChar = Token(getNextChar());
      return tok_newline;
    }

    // Identifier or keyword
    if (std::isalpha(lastChar) || lastChar == '_') {
      identifierStr.clear();
      identifierStr += char(lastChar);
      while (std::isalnum(lastChar = Token(getNextChar())) || lastChar == '_')
        identifierStr += char(lastChar);

      if (identifierStr == "print")
        return tok_print;
      return tok_identifier;
    }

    // Number (ints only; easy to extend later)
    if (std::isdigit(lastChar)) {
      std::string numStr;
      do {
        numStr += char(lastChar);
        lastChar = Token(getNextChar());
      } while (std::isdigit(lastChar));
      numVal = std::strtod(numStr.c_str(), nullptr);
      return tok_number;
    }

    // Comment
    if (lastChar == '#') {
      do {
        lastChar = Token(getNextChar());
      } while (lastChar != EOF && lastChar != '\n');
      if (lastChar != EOF)
        return getTok();
    }

    if (lastChar == EOF)
      return tok_eof;

    // Single-char tokens: = ( ) [ ] , .
    Token thisChar = Token(lastChar);
    lastChar = Token(getNextChar());
    return thisChar;
  }

  Token curTok = tok_eof;
  Location lastLocation;

  std::string identifierStr;
  double numVal = 0;

  Token lastChar = Token(' ');
  int curLineNum = 0;
  int curCol = 0;
  llvm::StringRef curLineBuffer = "\n";
};

class LexerBuffer final : public Lexer {
public:
  LexerBuffer(const char *begin, const char *end, std::string filename)
      : Lexer(std::move(filename)), current(begin), end(end) {}

private:
  llvm::StringRef readNextLine() override {
    auto *begin = current;
    while (current <= end && *current && *current != '\n')
      ++current;
    if (current <= end && *current)
      ++current;
    return llvm::StringRef(begin, static_cast<size_t>(current - begin));
  }

  const char *current;
  const char *end;
};

} // namespace tenso

#endif // TENSO_LEXER_H
