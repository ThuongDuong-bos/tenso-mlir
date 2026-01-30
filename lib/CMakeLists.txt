add_subdirectory(Parser)

add_mlir_dialect_library(MLIRTensoDialect
  Dialect.cpp
  TensoCombine.cpp
  MLIRGen.cpp
  ShapeInferencePass.cpp
  CSEPass.cpp
  LowerToAffineLoops.cpp
  LowerToLLVM.cpp
  Passes.cpp

  DEPENDS
  TensoOpsIncGen
  TensoShapeInferIncGen


  LINK_LIBS PUBLIC
  MLIRIR
  MLIRTensorDialect
  MLIRSideEffectInterfaces
  MLIRFuncDialect
  TensoParser
)

target_include_directories(MLIRTensoDialect PUBLIC
  ${PROJECT_SOURCE_DIR}/include
  ${PROJECT_BINARY_DIR}/include
)
