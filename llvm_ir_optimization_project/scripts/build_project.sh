#!/bin/bash

# LLVM IR Optimization Project - Build Script
# This script builds all components of the LLVM optimization project

set -e  # Exit on any error

PROJECT_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$PROJECT_ROOT"

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

print_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
print_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
print_warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
print_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Load environment variables
if [ -f "$PROJECT_ROOT/.project_env" ]; then
    source "$PROJECT_ROOT/.project_env"
    print_info "Loaded project environment"
else
    print_warning "Project environment file not found. Run setup_environment.sh first."
fi

# Build directories
BUILD_DIR="$PROJECT_ROOT/build"
SRC_DIR="$PROJECT_ROOT/src"
IR_DIR="$PROJECT_ROOT/ir_files"

# Create build directories
print_info "Creating build directories..."
mkdir -p $BUILD_DIR/{objects,shared_libs,executables}
mkdir -p $IR_DIR/{baseline,optimized,custom}

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to compile C code to LLVM IR
compile_to_ir() {
    local source_file=$1
    local output_file=$2
    local optimization_level=$3
    local extra_flags=$4
    
    print_info "Compiling $source_file to IR with -O$optimization_level..."
    
    if command_exists clang; then
        clang -S -emit-llvm -O$optimization_level $extra_flags \
              "$source_file" -o "$output_file"
        print_success "Generated: $(basename $output_file)"
    else
        print_error "clang not found. Cannot compile to LLVM IR."
        return 1
    fi
}

# Function to build executable
build_executable() {
    local source_file=$1
    local output_name=$2
    local optimization_level=$3
    local extra_flags=$4
    
    print_info "Building executable: $output_name with -O$optimization_level..."
    
    if command_exists clang; then
        clang $extra_flags -O$optimization_level \
              "$source_file" -o "$BUILD_DIR/executables/$output_name" -lm
        print_success "Built: $output_name"
    else
        print_error "clang not found. Cannot build executable."
        return 1
    fi
}

# Function to build LLVM pass
build_llvm_pass() {
    local pass_name=$1
    local source_file="$SRC_DIR/llvm_passes/$pass_name"
    local base_name="${pass_name%.cpp}"
    local object_file="$BUILD_DIR/objects/${base_name}.o"
    local shared_lib="$BUILD_DIR/shared_libs/${base_name}.so"
    
    if [ ! -f "$source_file" ]; then
        print_warning "LLVM pass source not found: $source_file"
        return 1
    fi
    
    print_info "Building LLVM pass: $pass_name..."
    
    # Get LLVM compilation flags
    if command_exists llvm-config; then
        CXXFLAGS=$(llvm-config --cxxflags)
        LDFLAGS=$(llvm-config --ldflags)
        LIBS=$(llvm-config --libs core analysis transformutils scalaropts)
        
        # Compile the pass
        clang++ -c $CXXFLAGS -fPIC "$source_file" -o "$object_file"
        
        # Create shared library
        clang++ -shared $LDFLAGS "$object_file" -o "$shared_lib" $LIBS
        
        print_success "Built LLVM pass: $(basename $shared_lib)"
    else
        print_error "llvm-config not found. Cannot build LLVM passes."
        return 1
    fi
}

# Build baseline versions
print_info "Building baseline implementations..."

# Baseline C code
BASELINE_SRC="$SRC_DIR/c_code/matrix_baseline.c"
if [ -f "$BASELINE_SRC" ]; then
    # Generate IR files
    compile_to_ir "$BASELINE_SRC" "$IR_DIR/baseline/matrix_baseline_O0.ll" "0" ""
    compile_to_ir "$BASELINE_SRC" "$IR_DIR/baseline/matrix_baseline_O2.ll" "2" ""
    compile_to_ir "$BASELINE_SRC" "$IR_DIR/baseline/matrix_baseline.ll" "1" ""
    
    # Build executables
    build_executable "$BASELINE_SRC" "baseline_exec" "0" ""
    build_executable "$BASELINE_SRC" "baseline_exec_O2" "2" ""
else
    print_error "Baseline source file not found: $BASELINE_SRC"
fi

# Build optimized versions
print_info "Building optimized implementations..."

OPTIMIZED_SRC="$SRC_DIR/c_code/matrix_optimized.c"
if [ -f "$OPTIMIZED_SRC" ]; then
    # Generate IR files
    compile_to_ir "$OPTIMIZED_SRC" "$IR_DIR/optimized/matrix_optimized.ll" "1" ""
    compile_to_ir "$OPTIMIZED_SRC" "$IR_DIR/optimized/matrix_optimized_O2.ll" "2" ""
    
    # Build executables
    build_executable "$OPTIMIZED_SRC" "optimized_exec" "2" ""
else
    print_error "Optimized source file not found: $OPTIMIZED_SRC"
fi

# Build performance measurement tool
PERF_SRC="$SRC_DIR/c_code/measure_performance.c"
if [ -f "$PERF_SRC" ]; then
    build_executable "$PERF_SRC" "measure_performance" "2" ""
else
    print_warning "Performance measurement source not found: $PERF_SRC"
fi

# Build LLVM optimization passes
print_info "Building custom LLVM optimization passes..."

LLVM_PASSES=("custom_opt_pass.cpp" "loop_optimization_pass.cpp")

for pass in "${LLVM_PASSES[@]}"; do
    build_llvm_pass "$pass"
done

# Apply custom optimization passes to generate custom IR
print_info "Applying custom optimization passes..."

CUSTOM_PASS="$BUILD_DIR/shared_libs/custom_opt_pass.so"
LOOP_PASS="$BUILD_DIR/shared_libs/loop_optimization_pass.so"
BASELINE_IR="$IR_DIR/baseline/matrix_baseline_O0.ll"

if [ -f "$CUSTOM_PASS" ] && [ -f "$LOOP_PASS" ] && [ -f "$BASELINE_IR" ]; then
    print_info "Applying custom optimization passes..."
    
    if command_exists opt; then
        # Try new pass manager syntax first (for LLVM 17+)
        print_info "Using new pass manager syntax (LLVM 17+)..."
        
        # Apply custom optimization pass using new syntax
        if opt -load-pass-plugin="$CUSTOM_PASS" -passes="custom_opt" \
            "$BASELINE_IR" -o "$IR_DIR/custom/matrix_with_pass.ll" -S 2>/dev/null; then
            print_success "Applied custom_opt pass using new pass manager"
        else
            print_error "Failed to apply custom_opt pass with new pass manager"
        fi
        
        # Apply loop optimization pass using new syntax
        if opt -load-pass-plugin="$LOOP_PASS" -passes="loop-opt" \
            "$BASELINE_IR" -o "$IR_DIR/custom/matrix_with_loop_opt.ll" -S 2>/dev/null; then
            print_success "Applied loop-opt pass using new pass manager"
        else
            print_error "Failed to apply loop-opt pass with new pass manager"
        fi
        
        # Apply multiple passes for fully optimized version using new syntax
        if opt -load-pass-plugin="$CUSTOM_PASS" -load-pass-plugin="$LOOP_PASS" \
            -passes="custom_opt,loop-opt" \
            "$BASELINE_IR" -o "$IR_DIR/custom/matrix_optimized_custom.ll" -S 2>/dev/null; then
            print_success "Applied multiple passes using new pass manager"
        else
            print_error "Failed to apply multiple passes with new pass manager"
        fi
        
        # Build executable from custom optimized IR
        if [ -f "$IR_DIR/custom/matrix_optimized_custom.ll" ]; then
            clang "$IR_DIR/custom/matrix_optimized_custom.ll" -o "$BUILD_DIR/executables/custom_opt_exec" -lm
            print_success "Built custom optimized executable"
        fi
        
        print_success "Generated custom optimized IR files"
    else
        print_error "opt tool not found. Cannot apply LLVM passes."
    fi
else
    print_warning "Cannot apply custom passes. Required files missing:"
    [ ! -f "$CUSTOM_PASS" ] && print_warning "  Missing: $CUSTOM_PASS"
    [ ! -f "$LOOP_PASS" ] && print_warning "  Missing: $LOOP_PASS"
    [ ! -f "$BASELINE_IR" ] && print_warning "  Missing: $BASELINE_IR"
fi

# Build test programs
print_info "Building test programs..."

TEST_FILES=(
    "tests/test_matrices/small_test.c"
    "tests/test_matrices/large_test.c" 
    "tests/validation/test_correctness.c"
)

for test_file in "${TEST_FILES[@]}"; do
    if [ -f "$PROJECT_ROOT/$test_file" ]; then
        base_name=$(basename "$test_file" .c)
        build_executable "$PROJECT_ROOT/$test_file" "${base_name}_test" "2" ""
        build_executable "$PROJECT_ROOT/$test_file" "${base_name}_test_O0" "0" ""
    else
        print_warning "Test file not found: $test_file"
    fi
done

# Generate build report
print_info "Generating build report..."

mkdir -p "$PROJECT_ROOT/results/reports"
BUILD_REPORT="$PROJECT_ROOT/results/reports/build_report.txt"

cat > "$BUILD_REPORT" << EOF
LLVM Optimization Project - Build Report
Generated: $(date)
Project Root: $PROJECT_ROOT

BUILD SUMMARY:
==============

Generated IR Files:
-------------------
$(find "$IR_DIR" -name "*.ll" -type f | sort | sed 's|.*ir_files/|  |')

Built Executables:
------------------
$(find "$BUILD_DIR/executables" -type f -executable | sort | sed 's|.*executables/|  |')

LLVM Passes:
------------
$(find "$BUILD_DIR/shared_libs" -name "*.so" | sort | sed 's|.*shared_libs/|  |')

Build completed successfully!

Next steps:
1. Run benchmarks: ./scripts/run_benchmarks.sh
2. Run validation: python3 tests/validation/validation_script.py
3. Analyze results: python3 src/analysis_scripts/analyze_ir.py
EOF

print_success "Build completed successfully!"
print_info "Build report saved to: $BUILD_REPORT"
print_info ""
print_info "Available executables in: $BUILD_DIR/executables/"
print_info "Generated IR files in: $IR_DIR/"
print_info ""
print_info "Next: Run './scripts/run_benchmarks.sh' to execute performance tests"
# Add to your build_project.sh in the "Build test programs" section
BENCH_SRC="$PROJECT_ROOT/tests/benchmark_large.c"
if [ -f "$BENCH_SRC" ]; then
    build_executable "$BENCH_SRC" "benchmark_large" "2" ""
    build_executable "$BENCH_SRC" "benchmark_large_O0" "0" ""
fi

# Build benchmark version
print_info "Building benchmark executable..."

BENCHMARK_SRC="$SRC_DIR/c_code/benchmark_matrix.c"
if [ -f "$BENCHMARK_SRC" ]; then
    # Build with different optimization levels
    build_executable "$BENCHMARK_SRC" "benchmark_matrix" "0" ""
    build_executable "$BENCHMARK_SRC" "benchmark_matrix_O2" "2" ""
    build_executable "$BENCHMARK_SRC" "benchmark_matrix_O3" "3" ""
    
    # Also generate IR for analysis
    compile_to_ir "$BENCHMARK_SRC" "$IR_DIR/baseline/benchmark_matrix_O0.ll" "0" ""
    compile_to_ir "$BENCHMARK_SRC" "$IR_DIR/optimized/benchmark_matrix_O2.ll" "2" ""
else
    print_warning "Benchmark source not found: $BENCHMARK_SRC"
fi

# Build large benchmark
print_info "Building large benchmark executable..."

LARGE_BENCH_SRC="$SRC_DIR/c_code/large_benchmark.c"
if [ -f "$LARGE_BENCH_SRC" ]; then
    build_executable "$LARGE_BENCH_SRC" "large_benchmark_O0" "0" ""
    build_executable "$LARGE_BENCH_SRC" "large_benchmark_O2" "2" ""
    build_executable "$LARGE_BENCH_SRC" "large_benchmark_O3" "3" ""
    print_success "Built large benchmark executables"
else
    print_warning "Large benchmark source not found: $LARGE_BENCH_SRC"
fi
