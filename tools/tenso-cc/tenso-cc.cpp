#include "tenso/AST.h"
#include "tenso/Lexer.h"
#include "tenso/Parser.h"
#include "tenso/MLIRGen.h"
#include "tenso/Dialect.h"
#include "tenso/Passes.h"

#include "mlir/Dialect/Func/IR/FuncOps.h"

#include "mlir/ExecutionEngine/ExecutionEngine.h"
#include "mlir/ExecutionEngine/OptUtils.h"

#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/MLIRContext.h"
#include "mlir/IR/Verifier.h"
#include "mlir/InitAllDialects.h"
#include "mlir/InitAllExtensions.h"
#include "mlir/InitAllPasses.h"
#include "mlir/Tools/mlir-opt/MlirOptMain.h"
#include "mlir/IR/DialectRegistry.h"

#include "mlir/Parser/Parser.h"
#include "mlir/Pass/PassManager.h"

#include "mlir/Target/LLVMIR/Dialect/Builtin/BuiltinToLLVMIRTranslation.h"
#include "mlir/Target/LLVMIR/Dialect/LLVMIR/LLVMToLLVMIRTranslation.h"
#include "mlir/Target/LLVMIR/Export.h"

#include "mlir/Transforms/Passes.h"

#include "llvm/ExecutionEngine/Orc/JITTargetMachineBuilder.h"
#include "llvm/IR/Module.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/ErrorOr.h"
#include "llvm/Support/MemoryBuffer.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/TargetSelect.h"
#include "llvm/Support/raw_ostream.h"

#include <memory>
#include <string>
#include <system_error>
#include <utility>

namespace cl = llvm::cl;

static cl::opt<std::string> inputFilename(cl::Positional,
                                          cl::desc("<input tenso file>"),
                                          cl::init("-"),
                                          cl::value_desc("filename"));

namespace {
enum class InputType { Tenso, MLIR };
} // namespace

static cl::opt<InputType> inputType(
    "x", cl::init(InputType::Tenso),
    cl::desc("Decide the input type"),
    cl::values(clEnumValN(InputType::Tenso, "tenso", "load the input as Tenso source")),
    cl::values(clEnumValN(InputType::MLIR, "mlir", "load the input as MLIR")));

namespace {
enum class Action {
  DumpAST,
  DumpMLIR,
  DumpMLIRAffine,
  DumpMLIRLLVM,
  DumpLLVMIR,
  RunJIT
};
} // namespace

static cl::opt<Action> emitAction(
    "emit", cl::desc("Select the kind of output desired"),
    cl::values(clEnumValN(Action::DumpAST, "ast", "dump parsed AST")),
    cl::values(clEnumValN(Action::DumpMLIR, "mlir", "dump Tenso MLIR")),
    cl::values(clEnumValN(Action::DumpMLIRAffine, "mlir-affine",
                          "dump MLIR after lowering to affine/memref")),
    cl::values(clEnumValN(Action::DumpMLIRLLVM, "mlir-llvm",
                          "dump MLIR after lowering to LLVM dialect")),
    cl::values(clEnumValN(Action::DumpLLVMIR, "llvm", "dump LLVM IR")),
    cl::values(clEnumValN(Action::RunJIT, "jit", "JIT and run main")));

static cl::opt<bool> enableOpt("opt", cl::desc("Enable optimizations"));

static std::unique_ptr<tenso::ModuleAST> parseTensoFile(llvm::StringRef filename) {
  llvm::ErrorOr<std::unique_ptr<llvm::MemoryBuffer>> fileOrErr =
      llvm::MemoryBuffer::getFileOrSTDIN(filename);
  if (std::error_code ec = fileOrErr.getError()) {
    llvm::errs() << "Could not open input file: " << ec.message() << "\n";
    return nullptr;
  }
  auto buffer = fileOrErr.get()->getBuffer();
  tenso::LexerBuffer lexer(buffer.begin(), buffer.end(), std::string(filename));
  tenso::Parser parser(lexer);
  return parser.parseModule();
}

static int loadMLIR(mlir::MLIRContext &context,
                    mlir::OwningOpRef<mlir::ModuleOp> &module) {
  // If input is Tenso source (or file doesn't end with .mlir), parse Tenso -> AST -> MLIR.
  if (inputType != InputType::MLIR &&
      !llvm::StringRef(inputFilename).ends_with(".mlir")) {
    auto ast = parseTensoFile(inputFilename);
    if (!ast)
      return 1;
    module = tenso::mlirGen(context, *ast);
    if (!module)
      return 1;
    return 0;
  }

  // Otherwise parse MLIR.
  llvm::ErrorOr<std::unique_ptr<llvm::MemoryBuffer>> fileOrErr =
      llvm::MemoryBuffer::getFileOrSTDIN(inputFilename);
  if (std::error_code ec = fileOrErr.getError()) {
    llvm::errs() << "Could not open input file: " << ec.message() << "\n";
    return 1;
  }
  llvm::SourceMgr sourceMgr;
  sourceMgr.AddNewSourceBuffer(std::move(*fileOrErr), llvm::SMLoc());
  module = mlir::parseSourceFile<mlir::ModuleOp>(sourceMgr, &context);
  if (!module) {
    llvm::errs() << "Error: can't load MLIR file " << inputFilename << "\n";
    return 1;
  }
  return 0;
}

static int loadAndProcessMLIR(mlir::MLIRContext &context,
                              mlir::OwningOpRef<mlir::ModuleOp> &module) {
  if (int err = loadMLIR(context, module))
    return err;

  // Verify early (very helpful)
  if (failed(mlir::verify(*module))) {
    llvm::errs() << "Initial module verification failed\n";
    return 1;
  }

  mlir::PassManager pm(&context);
  if (failed(mlir::applyPassManagerCLOptions(pm)))
    return 1;

  bool wantAffine = (emitAction >= Action::DumpMLIRAffine);
  bool wantLLVM = (emitAction >= Action::DumpMLIRLLVM);

  // Optional “frontend cleanup/opt” stage.
  if (enableOpt || wantAffine) {
    auto &fpm = pm.nest<mlir::func::FuncOp>();
    fpm.addPass(tenso::createShapeInferencePass());
    fpm.addPass(mlir::createCanonicalizerPass());
    fpm.addPass(tenso::createCSEPass());
  }

  if (wantAffine) {
    pm.addPass(tenso::createLowerToAffinePass());

    auto &fpm = pm.nest<mlir::func::FuncOp>();
  }

  if (wantLLVM) {
    pm.addPass(tenso::createLowerToLLVMPass());
  }

  if (failed(pm.run(*module))) {
    llvm::errs() << "Failed to run pass pipeline\n";
    return 1;
  }
  return 0;
}

static int dumpAST() {
  if (inputType == InputType::MLIR || llvm::StringRef(inputFilename).ends_with(".mlir")) {
    llvm::errs() << "-emit=ast requires Tenso source input (not MLIR).\n";
    return 1;
  }

  auto ast = parseTensoFile(inputFilename);
  if (!ast)
    return 1;

  // Your AST.cpp provides: namespace tenso { void dump(ModuleAST &); }
  tenso::dump(*ast);
  return 0;
}


static int dumpLLVMIR(mlir::ModuleOp module) {
  mlir::registerBuiltinDialectTranslation(*module->getContext());
  mlir::registerLLVMDialectTranslation(*module->getContext());

  llvm::LLVMContext llvmContext;
  auto llvmModule = mlir::translateModuleToLLVMIR(module, llvmContext);
  if (!llvmModule) {
    llvm::errs() << "Failed to emit LLVM IR\n";
    return 1;
  }

  llvm::InitializeNativeTarget();
  llvm::InitializeNativeTargetAsmPrinter();

  auto tmBuilderOrError = llvm::orc::JITTargetMachineBuilder::detectHost();
  if (!tmBuilderOrError) {
    llvm::errs() << "Could not create JITTargetMachineBuilder\n";
    return 1;
  }
  auto tmOrError = tmBuilderOrError->createTargetMachine();
  if (!tmOrError) {
    llvm::errs() << "Could not create TargetMachine\n";
    return 1;
  }
  mlir::ExecutionEngine::setupTargetTripleAndDataLayout(llvmModule.get(),
                                                        tmOrError.get().get());

  auto optPipeline = mlir::makeOptimizingTransformer(
      /*optLevel=*/enableOpt ? 3 : 0, /*sizeLevel=*/0,
      /*targetMachine=*/nullptr);
  if (auto err = optPipeline(llvmModule.get())) {
    llvm::errs() << "Failed to optimize LLVM IR: " << err << "\n";
    return 1;
  }

  llvm::outs() << *llvmModule << "\n";
  return 0;
}

static int runJit(mlir::ModuleOp module) {
  llvm::InitializeNativeTarget();
  llvm::InitializeNativeTargetAsmPrinter();

  mlir::registerBuiltinDialectTranslation(*module->getContext());
  mlir::registerLLVMDialectTranslation(*module->getContext());

  auto optPipeline = mlir::makeOptimizingTransformer(
      /*optLevel=*/enableOpt ? 3 : 0, /*sizeLevel=*/0,
      /*targetMachine=*/nullptr);

  mlir::ExecutionEngineOptions opts;
  opts.transformer = optPipeline;

  auto maybeEngine = mlir::ExecutionEngine::create(module, opts);
  if (!maybeEngine) {
    llvm::errs() << "Failed to construct ExecutionEngine\n";
    return 1;
  }
  auto &engine = maybeEngine.get();

  if (auto err = engine->invokePacked("main")) {
    llvm::errs() << "JIT invocation failed\n";
    return 1;
  }
  return 0;
}

int main(int argc, char **argv) {
  mlir::registerAsmPrinterCLOptions();
  mlir::registerMLIRContextCLOptions();
  mlir::registerPassManagerCLOptions();

  cl::ParseCommandLineOptions(argc, argv, "tenso compiler\n");

  if (emitAction == Action::DumpAST)
    return dumpAST();

  mlir::DialectRegistry registry;
  registerAllDialects(registry);
  tenso::registerTensoPasses();

  mlir::MLIRContext context(registry);
  context.getOrLoadDialect<mlir::func::FuncDialect>();
  context.getOrLoadDialect<tenso::TensoDialect>();

  mlir::OwningOpRef<mlir::ModuleOp> module;
  if (int err = loadAndProcessMLIR(context, module))
    return err;

  // If output is MLIR variants, just print and exit.
  if (emitAction == Action::DumpMLIR ||
      emitAction == Action::DumpMLIRAffine ||
      emitAction == Action::DumpMLIRLLVM) {
    module->print(llvm::outs());
    llvm::outs() << "\n";
    return 0;
  }

  if (emitAction == Action::DumpLLVMIR)
    return dumpLLVMIR(*module);

  if (emitAction == Action::RunJIT)
    return runJit(*module);

  llvm::errs() << "Unknown -emit action\n";
  return 1;
}


