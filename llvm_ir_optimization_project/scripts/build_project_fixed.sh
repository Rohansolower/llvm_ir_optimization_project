#!/bin/bash
echo "Building LLVM Optimization Project..."

# Get LLVM configuration
LLVM_VERSION=$(llvm-config --version)
echo "Using LLVM version: $LLVM_VERSION"

# Create build directories
mkdir -p build/executables
mkdir -p build/objects
mkdir -p build/shared_libs

# Build custom optimization pass as a shared library
echo "Building custom optimization pass..."
clang++ -fPIC -shared \
    src/llvm_passes/custom_opt_pass.cpp \
    -o build/shared_libs/custom_opt_pass.so \
    $(llvm-config --cxxflags --ldflags --libs core) \
    -I./include

# Build test executables if source files exist
echo "Building test executables..."

# Check for and build test files
if [ -f "src/tests/small_test.cpp" ]; then
    clang++ -O2 src/tests/small_test.cpp -o build/executables/small_test_test
fi

if [ -f "src/tests/large_test.cpp" ]; then
    clang++ -O2 src/tests/large_test.cpp -o build/executables/large_test_test
fi

if [ -f "src/tests/test_correctness.cpp" ]; then
    clang++ -O2 src/tests/test_correctness.cpp -o build/executables/test_correctness_test
fi

# Create a dummy custom_opt_exec if the real one doesn't exist
if [ ! -f "build/executables/custom_opt_exec" ]; then
    echo "Creating placeholder custom_opt_exec..."
    echo '#!/bin/bash
    echo "Custom optimization executable - use opt tool with custom pass instead"
    echo "Example: opt -load ./build/shared_libs/custom_opt_pass.so -custom_opt input.bc -o output.bc"
    ' > build/executables/custom_opt_exec
    chmod +x build/executables/custom_opt_exec
fi

echo "Build completed!"
ls -la build/executables/
