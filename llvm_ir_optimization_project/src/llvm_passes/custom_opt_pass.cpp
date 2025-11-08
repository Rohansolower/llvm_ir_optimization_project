#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

namespace {
  struct CustomOptPass : public PassInfoMixin<CustomOptPass> {
    PreservedAnalyses run(Function &F, FunctionAnalysisManager &AM) {
      errs() << "CustomOptPass: Analyzing function - " << F.getName() << "\n";
      
      // Count basic blocks and instructions
      int bbCount = 0;
      int instCount = 0;
      
      for (auto &BB : F) {
        bbCount++;
        for (auto &I : BB) {
          instCount++;
        }
      }
      
      errs() << "  Basic blocks: " << bbCount << ", Instructions: " << instCount << "\n";
      return PreservedAnalyses::all(); // No changes made
    }
  };
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo
llvmGetPassPluginInfo() {
  return {
    LLVM_PLUGIN_API_VERSION, "CustomOptPass", "v0.1",
    [](PassBuilder &PB) {
      PB.registerPipelineParsingCallback(
        [](StringRef Name, FunctionPassManager &FPM,
           ArrayRef<PassBuilder::PipelineElement>) {
          if (Name == "custom_opt") {
            FPM.addPass(CustomOptPass());
            return true;
          }
          return false;
        });
    }
  };
}
