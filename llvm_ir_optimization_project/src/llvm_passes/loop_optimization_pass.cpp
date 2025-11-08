#include "llvm/Passes/PassPlugin.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/Analysis/ScalarEvolution.h"
#include "llvm/Analysis/ScalarEvolutionExpressions.h"
#include "llvm/Transforms/Utils/LoopUtils.h"
#include "llvm/Transforms/Utils/UnrollLoop.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

namespace {
    class LoopOptimizationPass : public PassInfoMixin<LoopOptimizationPass> {
    public:
        PreservedAnalyses run(Function &F, FunctionAnalysisManager &FAM) {
            bool changed = false;
            
            errs() << "\n=== LoopOptimizationPass: Analyzing function '" << F.getName() << "' ===\n";
            
            auto &LI = FAM.getResult<LoopAnalysis>(F);
            auto &SE = FAM.getResult<ScalarEvolutionAnalysis>(F);
            
            // Analyze and optimize loops
            for (auto *loop : LI) {
                changed |= optimizeLoop(loop, SE);
            }
            
            return changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
        }
        
    private:
        bool optimizeLoop(Loop *L, ScalarEvolution &SE) {
            bool changed = false;
            
            errs() << "Analyzing loop at depth " << L->getLoopDepth() << "\n";
            
            // Apply different optimizations based on loop characteristics
            if (shouldUnrollLoop(L, SE)) {
                errs() << "  -> Applying loop unrolling\n";
                changed |= unrollLoop(L);
            }
            
            if (shouldInterchangeLoops(L)) {
                errs() << "  -> Applying loop interchange\n";
                changed |= interchangeLoops(L);
            }
            
            if (shouldBlockLoops(L)) {
                errs() << "  -> Applying loop blocking/tiling\n";
                changed |= applyLoopBlocking(L);
            }
            
            // Optimize loop-invariant code
            changed |= hoistLoopInvariantCode(L);
            
            return changed;
        }
        
        bool shouldUnrollLoop(Loop *L, ScalarEvolution &SE) {
            // Only unroll small, tight loops
            if (L->getLoopDepth() != 1) return false;
            
            // Check if we can compute trip count
            if (auto *tripCount = SE.getBackedgeTakenCount(L)) {
                if (auto *tripCountConst = dyn_cast<SCEVConstant>(tripCount)) {
                    uint64_t count = tripCountConst->getValue()->getZExtValue();
                    if (count > 0 && count <= 16) { // Small trip count
                        errs() << "  Loop has small trip count: " << count << "\n";
                        return true;
                    }
                }
            }
            
            return false;
        }
        
        bool unrollLoop(Loop *L) {
            BasicBlock *header = L->getHeader();
            errs() << "  Unrolling loop with header: " << header->getName() << "\n";
            return false; // Placeholder
        }
        
        bool shouldInterchangeLoops(Loop *L) {
            if (L->getSubLoops().empty()) return false;
            
            for (auto *subLoop : L->getSubLoops()) {
                if (!subLoop->getSubLoops().empty()) {
                    errs() << "  Found nested loop structure (potential for interchange)\n";
                    return true;
                }
            }
            
            return false;
        }
        
        bool interchangeLoops(Loop *L) {
            errs() << "  Would interchange loops here in full implementation\n";
            return false;
        }
        
        bool shouldBlockLoops(Loop *L) {
            if (L->getLoopDepth() < 2) return false;
            
            int depth = 0;
            Loop *current = L;
            while (current) {
                depth++;
                if (!current->getSubLoops().empty()) {
                    current = *current->getSubLoops().begin();
                } else {
                    break;
                }
            }
            
            if (depth >= 3) {
                errs() << "  Found deeply nested loops (depth=" << depth 
                       << "), good candidate for blocking\n";
                return true;
            }
            
            return false;
        }
        
        bool applyLoopBlocking(Loop *L) {
            errs() << "  Would apply loop blocking here in full implementation\n";
            return false;
        }
        
        bool hoistLoopInvariantCode(Loop *L) {
            bool changed = false;
            
            for (auto *block : L->getBlocks()) {
                for (auto &I : *block) {
                    if (isLoopInvariant(&I, L)) {
                        errs() << "  Hoisting loop-invariant instruction: " << I << "\n";
                        
                        BasicBlock *preheader = L->getLoopPreheader();
                        if (preheader) {
                            I.moveBefore(preheader->getTerminator());
                            changed = true;
                        }
                    }
                }
            }
            
            return changed;
        }
        
        bool isLoopInvariant(Instruction *I, Loop *L) {
            if (I->mayReadFromMemory() || I->mayWriteToMemory()) {
                return false;
            }
            
            for (auto &op : I->operands()) {
                if (auto *inst = dyn_cast<Instruction>(op)) {
                    if (L->contains(inst->getParent())) {
                        return false;
                    }
                }
            }
            
            return true;
        }
    };
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo
llvmGetPassPluginInfo() {
    return {
        LLVM_PLUGIN_API_VERSION, "LoopOptimizationPass", "v0.1",
        [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, FunctionPassManager &FPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                    if (Name == "loop-opt") {
                        FPM.addPass(LoopOptimizationPass());
                        return true;
                    }
                    return false;
                });
        }};
}
