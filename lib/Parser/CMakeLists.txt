add_library(TensoParser
  AST.cpp
  Parser.cpp
)

target_include_directories(TensoParser
  PUBLIC
    ${PROJECT_SOURCE_DIR}/include
)

target_link_libraries(TensoParser
  PUBLIC
    LLVMSupport
)
