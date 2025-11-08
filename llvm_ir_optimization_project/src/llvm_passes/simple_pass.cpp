#include "llvm/Pass.h"
#include "llvm/IR/Function.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

namespace {
  struct SimplePass : public FunctionPass {
    static char ID;
    SimplePass() : FunctionPass(ID) {}

    bool runOnFunction(Function &F) override {
      errs() << "SimplePass: Found function: " << F.getName() << "\n";
      return false;
    }
  };
}

char SimplePass::ID = 0;

static RegisterPass<SimplePass> X("simplepass", "Simple Pass");
