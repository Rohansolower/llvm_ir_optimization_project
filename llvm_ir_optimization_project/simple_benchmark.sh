#!/bin/bash

PROJECT_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$PROJECT_ROOT"

echo "========================================"
echo "Simple Performance Benchmark"
echo "========================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

print_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
print_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }

# Test each executable
for exec_name in "baseline_exec" "optimized_exec"; do
    exec_path="./build/executables/$exec_name"
    
    if [ -f "$exec_path" ]; then
        print_info "Testing $exec_name..."
        
        # Warmup
        "$exec_path" > /dev/null 2>&1
        
        # Measure time
        start_time=$(date +%s%3N)
        for i in {1..3}; do
            "$exec_path" > /dev/null 2>&1
        done
        end_time=$(date +%s%3N)
        
        total_time=$((end_time - start_time))
        avg_time=$(echo "scale=3; $total_time / 3000" | bc -l)
        
        print_success "$exec_name: Average time: ${avg_time}s"
        echo ""
    else
        echo -e "${RED}[ERROR]${NC} Executable not found: $exec_name"
    fi
done

echo "Benchmark completed!"
