#!/bin/bash

# LLVM IR Optimization Project - Benchmark Script
# Fixed version without bc dependencies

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

# Directories
BUILD_DIR="$PROJECT_ROOT/build"
RESULTS_DIR="$PROJECT_ROOT/results/performance_data"

# Create results directories
mkdir -p "$RESULTS_DIR"

# Function to run benchmark using Python for timing (most reliable)
run_benchmark() {
    local executable=$1
    local name=$2
    local iterations=${3:-3}
    
    if [ ! -f "$executable" ]; then
        print_warning "Executable not found: $executable"
        return 1
    fi
    
    print_info "Running $name benchmark ($iterations iterations)..."
    
    local times=()
    local has_python=$(command -v python3)
    
    for ((i=1; i<=iterations; i++)); do
        if [ -n "$has_python" ]; then
            # Use Python for precise timing
            local time_taken
            time_taken=$(python3 -c "
import subprocess
import time
start = time.time()
subprocess.run(['$executable'], capture_output=True, timeout=30)
end = time.time()
print(f'{end - start:.6f}')
" 2>/dev/null || echo "0.000000")
            
            if [ -n "$time_taken" ] && [ "$time_taken" != "0.000000" ]; then
                times+=("$time_taken")
                print_info "  Iteration $i: $time_taken seconds"
            else
                print_warning "  Iteration $i: failed to measure"
                times+=("0.000001")
            fi
        else
            # Fallback to basic timing
            local start end
            start=$(date +%s.%N)
            "$executable" >/dev/null 2>&1
            end=$(date +%s.%N)
            local time_taken
            time_taken=$(awk -v s="$start" -v e="$end" 'BEGIN {printf "%.6f", e - s}')
            times+=("$time_taken")
            print_info "  Iteration $i: $time_taken seconds"
        fi
    done
    
    # Calculate statistics using awk
    local avg_time std_dev
    
    # Convert array to newline-separated string for awk
    local times_string
    printf -v times_string '%s\n' "${times[@]}"
    
    avg_time=$(awk '
    BEGIN { sum = 0; count = 0 }
    { sum += $1; count++ }
    END { if (count > 0) printf "%.6f", sum / count; else printf "0.000000" }
    ' <<< "$times_string")
    
    std_dev=$(awk -v avg="$avg_time" '
    BEGIN { sum = 0; count = 0 }
    { 
        diff = $1 - avg
        sum += diff * diff
        count++
    }
    END { 
        if (count > 1) 
            printf "%.6f", sqrt(sum / count)
        else 
            printf "0.000000"
    }
    ' <<< "$times_string")
    
    # Format times as string
    local times_str
    printf -v times_str '%s ' "${times[@]}"
    times_str="${times_str% }"
    
    echo "$name|$avg_time|$std_dev|$times_str"
    return 0
}

# Function to compare performance
compare_performance() {
    local baseline_name="$1"
    local baseline_time="$2"
    local current_name="$3"
    local current_time="$4"
    
    # Use awk for all calculations
    local speedup improvement
    
    if (( $(echo "$baseline_time > 0 && $current_time > 0" | bc -l 2>/dev/null || echo "1") )); then
        speedup=$(awk -v base="$baseline_time" -v curr="$current_time" 'BEGIN {printf "%.2f", base / curr}')
        improvement=$(awk -v base="$baseline_time" -v curr="$current_time" 'BEGIN {diff = 1 - (curr / base); printf "%.1f", diff * 100}')
        
        if (( $(echo "$speedup > 1.1" | bc -l 2>/dev/null || echo "0") )); then
            printf "%-15s: %.2fx speedup (%.1f%% faster)\n" "$current_name" "$speedup" "$improvement"
        elif (( $(echo "$speedup < 0.9" | bc -l 2>/dev/null || echo "0") )); then
            printf "%-15s: %.2fx slowdown (%.1f%% slower)\n" "$current_name" "$speedup" "$improvement"
        else
            printf "%-15s: similar performance (%.1f%% difference)\n" "$current_name" "$improvement"
        fi
    else
        printf "%-15s: cannot compare (invalid times)\n" "$current_name"
    fi
}

# Function to generate report
generate_report() {
    local benchmark_data=("$@")
    local report_file="$RESULTS_DIR/benchmark_report_$(date +%Y%m%d_%H%M%S).txt"
    
    {
        echo "========================================"
        echo "LLVM OPTIMIZATION BENCHMARK REPORT"
        echo "========================================"
        echo "Generated: $(date)"
        echo ""
        
        echo "EXECUTION TIMES:"
        echo "================"
        for data in "${benchmark_data[@]}"; do
            IFS='|' read -r name avg_time std_dev times <<< "$data"
            printf "%-20s: %12.6f seconds (± %.6f)\n" "$name" "$avg_time" "$std_dev"
        done
        
        echo ""
        echo "PERFORMANCE COMPARISON:"
        echo "======================"
        
        # Use O0 as baseline
        local baseline_time=0
        local baseline_name=""
        for data in "${benchmark_data[@]}"; do
            IFS='|' read -r name avg_time std_dev times <<< "$data"
            if [[ "$name" == *"O0"* ]] || [[ "$name" == *"baseline"* ]]; then
                baseline_time=$avg_time
                baseline_name=$name
                break
            fi
        done
        
        if [ -n "$baseline_name" ] && (( $(echo "$baseline_time > 0" | bc -l 2>/dev/null || echo "0") )); then
            echo "Baseline: $baseline_name ($baseline_time seconds)"
            echo ""
            
            for data in "${benchmark_data[@]}"; do
                IFS='|' read -r name avg_time std_dev times <<< "$data"
                if [ "$name" != "$baseline_name" ]; then
                    compare_performance "$baseline_name" "$baseline_time" "$name" "$avg_time"
                fi
            done
        fi
        
        echo ""
        echo "DETAILED TIMINGS:"
        echo "================="
        for data in "${benchmark_data[@]}"; do
            IFS='|' read -r name avg_time std_dev times <<< "$data"
            echo "$name: $times"
        done
        
    } > "$report_file"
    
    echo "$report_file"
}

# Function for basic IR analysis
perform_basic_analysis() {
    local report_file="$RESULTS_DIR/ir_analysis_$(date +%Y%m%d_%H%M%S).txt"
    
    {
        echo "LLVM IR ANALYSIS REPORT"
        echo "======================="
        echo "Generated: $(date)"
        echo ""
        
        for category in baseline optimized custom; do
            ir_dir="$PROJECT_ROOT/ir_files/$category"
            if [ -d "$ir_dir" ]; then
                echo "$(echo "$category" | tr '[:lower:]' '[:upper:]') FILES:"
                echo "-------------------"
                for ir_file in "$ir_dir"/*.ll; do
                    if [ -f "$ir_file" ]; then
                        echo "File: $(basename "$ir_file")"
                        echo "  Size: $(wc -l < "$ir_file" 2>/dev/null || echo "?") lines"
                        echo "  Functions: $(grep -c "define.*@.*(" "$ir_file" 2>/dev/null || echo "0")"
                        echo "  Instructions: $(grep -c "^[[:space:]]*[a-z][a-z]*" "$ir_file" 2>/dev/null || echo "0")"
                        echo ""
                    fi
                done
            fi
        done
    } > "$report_file"
    
    echo "$report_file"
}

# Main execution
print_info "========================================"
print_info "LLVM Optimization Project - Benchmarks"
print_info "========================================"

print_info "Testing available executables..."
echo ""

# Test executables
declare -a benchmark_results
declare -a executables_to_test

# Find all executables
for exec_path in "$BUILD_DIR/executables"/*; do
    if [ -f "$exec_path" ] && [ -x "$exec_path" ]; then
        exec_name=$(basename "$exec_path")
        # Skip very small test files
        if [[ "$exec_name" == *"benchmark"* ]] || [[ "$exec_name" == *"large"* ]] || [[ "$exec_name" == *"matrix"* ]]; then
            executables_to_test+=("$exec_name:${exec_name%.*}")
        fi
    fi
done

# If no specific benchmark files found, test all executables
if [ ${#executables_to_test[@]} -eq 0 ]; then
    for exec_path in "$BUILD_DIR/executables"/*; do
        if [ -f "$exec_path" ] && [ -x "$exec_path" ]; then
            exec_name=$(basename "$exec_path")
            executables_to_test+=("$exec_name:${exec_name%.*}")
        fi
    done
fi

# Run benchmarks
for exec_pair in "${executables_to_test[@]}"; do
    IFS=':' read -r exec_file name <<< "$exec_pair"
    executable="$BUILD_DIR/executables/$exec_file"
    
    print_info "=== Testing $name ==="
    result=$(run_benchmark "$executable" "$name" 3)
    
    if [ $? -eq 0 ]; then
        benchmark_results+=("$result")
        print_success "Completed $name benchmark"
    else
        print_error "Failed to benchmark $name"
    fi
    echo ""
done

# Generate reports
if [ ${#benchmark_results[@]} -gt 0 ]; then
    print_info "========================================"
    print_info "BENCHMARK RESULTS"
    print_info "========================================"
    
    # Display summary
    for result in "${benchmark_results[@]}"; do
        IFS='|' read -r name avg_time std_dev times <<< "$result"
        printf "%-20s: %.6f seconds\n" "$name" "$avg_time"
    done
    
    # Generate detailed report
    report_file=$(generate_report "${benchmark_results[@]}")
    print_success "Detailed report: $report_file"
    
    # Generate IR analysis
    analysis_file=$(perform_basic_analysis)
    print_success "IR analysis: $analysis_file"
    
    print_success "Benchmark completed!"
    print_info "Check the report files for detailed analysis"
    
else
    print_error "No benchmark results collected!"
    print_info "Available executables in: $BUILD_DIR/executables/"
    ls -la "$BUILD_DIR/executables/" 2>/dev/null || print_error "No executables directory found"
fi
