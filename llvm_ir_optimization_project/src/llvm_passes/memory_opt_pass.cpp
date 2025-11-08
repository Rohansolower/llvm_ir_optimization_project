#include "llvm/Pass.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/IRBuilder.h"
#include "llvm/Analysis/AliasAnalysis.h"
#include "llvm/Analysis/MemoryDependenceAnalysis.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/IR/LegacyPassManager.h"
#include "llvm/Transforms/IPO/PassManagerBuilder.h"
#include "llvm/Transforms/Utils/Local.h"

using namespace llvm;

namespace {
    class MemoryOptPass : public FunctionPass {
    public:
        static char ID;
        MemoryOptPass() : FunctionPass(ID) {}
        
        bool runOnFunction(Function &F) override {
            bool changed = false;
            
            errs() << "\n=== MemoryOptPass: Analyzing function '" << F.getName() << "' ===\n";
            
            auto &AA = getAnalysis<AAResultsWrapperPass>().getAAResults();
            auto &MD = getAnalysis<MemoryDependenceWrapperPass>().getMemDep();
            auto &LI = getAnalysis<LoopInfoWrapperPass>().getLoopInfo();
            
            // Apply memory optimizations
            changed |= optimizeMemoryAccessPatterns(F, LI);
            changed |= eliminateRedundantLoads(F, MD);
            changed |= coalesceMemoryOperations(F);
            changed |= optimizeArrayAccesses(F, LI);
            
            return changed;
        }
        
        void getAnalysisUsage(AnalysisUsage &AU) const override {
            AU.addRequired<AAResultsWrapperPass>();
            AU.addRequired<MemoryDependenceWrapperPass>();
            AU.addRequired<LoopInfoWrapperPass>();
            AU.setPreservesCFG();
        }
        
    private:
        bool optimizeMemoryAccessPatterns(Function &F, LoopInfo &LI) {
            bool changed = false;
            
            for (auto &BB : F) {
                for (auto &I : BB) {
                    if (auto *load = dyn_cast<LoadInst>(&I)) {
                        if (isStridedAccess(load, LI)) {
                            errs() << "Found strided memory access: " << *load << "\n";
                            changed |= optimizeStridedAccess(load);
                        }
                    }
                    
                    if (auto *store = dyn_cast<StoreInst>(&I)) {
                        if (isMatrixStorePattern(store, LI)) {
                            errs() << "Found matrix store pattern: " << *store << "\n";
                        }
                    }
                }
            }
            
            return changed;
        }
        
        bool eliminateRedundantLoads(Function &F, MemoryDependenceResults &MD) {
            bool changed = false;
            std::vector<LoadInst*> loadsToRemove;
            
            for (auto &BB : F) {
                for (auto &I : BB) {
                    if (auto *load = dyn_cast<LoadInst>(&I)) {
                        // Check if this load is redundant
                        if (isLoadRedundant(load, MD)) {
                            errs() << "Eliminating redundant load: " << *load << "\n";
                            loadsToRemove.push_back(load);
                        }
                    }
                }
            }
            
            // Remove redundant loads
            for (auto *load : loadsToRemove) {
                load->replaceAllUsesWith(load->getOperand(0));
                load->eraseFromParent();
                changed = true;
            }
            
            return changed;
        }
        
        bool coalesceMemoryOperations(Function &F) {
            bool changed = false;
            
            // Look for consecutive memory operations that can be coalesced
            for (auto &BB : F) {
                std::vector<Instruction*> memoryOps;
                
                for (auto &I : BB) {
                    if (isa<LoadInst>(&I) || isa<StoreInst>(&I)) {
                        memoryOps.push_back(&I);
                    }
                }
                
                // Try to coalesce consecutive operations
                changed |= tryCoalesceOperations(memoryOps);
            }
            
            return changed;
        }
        
        bool optimizeArrayAccesses(Function &F, LoopInfo &LI) {
            bool changed = false;
            
            for (auto *loop : LI) {
                if (isMatrixLoop(loop)) {
                    errs() << "Optimizing array accesses in matrix loop\n";
                    changed |= optimizeMatrixArrayAccesses(loop);
                }
            }
            
            return changed;
        }
        
        bool isStridedAccess(LoadInst *load, LoopInfo &LI) {
            // Check if this load has a strided access pattern
            // Common in matrix operations: A[i][k], B[k][j], etc.
            
            auto *gep = dyn_cast<GetElementPtrInst>(load->getPointerOperand());
            if (!gep) return false;
            
            // Check if we're in a loop
            auto *loop = LI.getLoopFor(load->getParent());
            if (!loop) return false;
            
            // Simple heuristic: if GEP has multiple indices, might be strided
            return gep->getNumIndices() >= 2;
        }
        
        bool optimizeStridedAccess(LoadInst *load) {
            // Attempt to optimize strided memory access
            // This could involve prefetching, reordering, etc.
            
            IRBuilder<> builder(load);
            
            // Example: Add prefetch intrinsic for strided access
            // builder.CreatePrefetch(load->getPointerOperand(), ...);
            
            errs() << "  Would optimize strided access here\n";
            return false;
        }
        
        bool isMatrixStorePattern(StoreInst *store, LoopInfo &LI) {
            // Check if this store follows matrix computation pattern
            auto *loop = LI.getLoopFor(store->getParent());
            if (!loop || loop->getLoopDepth() < 2) return false;
            
            // Check if store is to an array element
            auto *gep = dyn_cast<GetElementPtrInst>(store->getPointerOperand());
            if (!gep) return false;
            
            return gep->getNumIndices() >= 2; // Multi-dimensional access
        }
        
        bool isLoadRedundant(LoadInst *load, MemoryDependenceResults &MD) {
            // Check if this load reads the same value as a previous load
            auto *dep = MD.getDependency(load);
            if (auto *depLoad = dyn_cast_or_null<LoadInst>(dep)) {
                // Same location, no intervening stores
                if (load->getPointerOperand() == depLoad->getPointerOperand()) {
                    return true;
                }
            }
            
            return false;
        }
        
        bool tryCoalesceOperations(const std::vector<Instruction*> &ops) {
            if (ops.size() < 2) return false;
            
            // Look for consecutive loads/stores to adjacent memory locations
            for (size_t i = 0; i < ops.size() - 1; i++) {
                if (areAdjacentMemoryOps(ops[i], ops[i + 1])) {
                    errs() << "Found adjacent memory operations that could be coalesced:\n";
                    errs() << "  " << *ops[i] << "\n";
                    errs() << "  " << *ops[i + 1] << "\n";
                    return true;
                }
            }
            
            return false;
        }
        
        bool areAdjacentMemoryOps(Instruction *op1, Instruction *op2) {
            // Check if two memory operations access adjacent locations
            Value *ptr1 = nullptr, *ptr2 = nullptr;
            
            if (auto *load1 = dyn_cast<LoadInst>(op1)) ptr1 = load1->getPointerOperand();
            if (auto *store1 = dyn_cast<StoreInst>(op1)) ptr1 = store1->getPointerOperand();
            if (auto *load2 = dyn_cast<LoadInst>(op2)) ptr2 = load2->getPointerOperand();
            if (auto *store2 = dyn_cast<StoreInst>(op2)) ptr2 = store2->getPointerOperand();
            
            if (!ptr1 || !ptr2) return false;
            
            // Check if they are GEPs with constant offset difference
            auto *gep1 = dyn_cast<GetElementPtrInst>(ptr1);
            auto *gep2 = dyn_cast<GetElementPtrInst>(ptr2);
            
            if (!gep1 || !gep2) return false;
            
            // Simplified check - in real implementation, analyze indices
            return gep1->getPointerOperand() == gep2->getPointerOperand();
        }
        
        bool isMatrixLoop(Loop *L) {
            // Check if this loop has matrix multiplication characteristics
            if (L->getLoopDepth() < 2) return false;
            
            // Count memory operations in loop
            int memoryOps = 0;
            for (auto *block : L->getBlocks()) {
                for (auto &I : *block) {
                    if (isa<LoadInst>(&I) || isa<StoreInst>(&I)) {
                        memoryOps++;
                    }
                }
            }
            
            // Matrix loops typically have many memory operations
            return memoryOps >= 10;
        }
        
        bool optimizeMatrixArrayAccesses(Loop *L) {
            // Optimize array accesses in matrix loops
            bool changed = false;
            
            for (auto *block : L->getBlocks()) {
                for (auto &I : *block) {
                    if (auto *gep = dyn_cast<GetElementPtrInst>(&I)) {
                        if (isMatrixStyleGEP(gep)) {
                            errs() << "Optimizing matrix GEP: " << *gep << "\n";
                            changed |= optimizeMatrixGEP(gep);
                        }
                    }
                }
            }
            
            return changed;
        }
        
        bool isMatrixStyleGEP(GetElementPtrInst *gep) {
            // Check if this GEP looks like matrix element access
            return gep->getNumIndices() >= 2;
        }
        
        bool optimizeMatrixGEP(GetElementPtrInst *gep) {
            // Optimize matrix-style getelementptr instructions
            // Could involve common subexpression elimination, etc.
            
            IRBuilder<> builder(gep);
            
            // Example: If we see patterns like A[i][j] and A[i][k],
            // we could hoist the A[i] computation
            
            errs() << "  Would optimize matrix GEP here\n";
            return false;
        }
    };
}

char MemoryOptPass::ID = 0;

// Register the pass
static RegisterPass<MemoryOptPass> Z("memory-opt", 
    "Memory Optimization Pass for Matrix Operations", false, false);

static void registerMemoryOptPass(const PassManagerBuilder &,
                                 legacy::PassManagerBase &PM) {
    PM.add(new MemoryOptPass());
}

static RegisterStandardPasses
RegisterMemoryPass(PassManagerBuilder::EP_EarlyAsPossible,
                   registerMemoryOptPass);
