add_mlir_tool(tenso-opt
  tenso-opt.cpp
)

target_include_directories(tenso-opt PRIVATE
  ${PROJECT_SOURCE_DIR}/include
  ${PROJECT_BINARY_DIR}/include
)

target_link_libraries(tenso-opt PRIVATE  
  MLIRTensoDialect  
    
  MLIRRegisterAllDialects  
  MLIRRegisterAllExtensions  
  MLIRMlirOptMain  
  MLIRIR  
  MLIRParser  
  MLIRPass  
  MLIRSupport  
)
