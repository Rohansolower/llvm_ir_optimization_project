#!/bin/bash

# LLVM IR Optimization Project - Benchmark Script
# This script runs performance benchmarks on all built executables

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
fi

# Directories
BUILD_DIR="$PROJECT_ROOT/build"
RESULTS_DIR="$PROJECT_ROOT/results/performance_data"
REPORTS_DIR="$PROJECT_ROOT/results/reports"

# Create results directories
mkdir -p "$RESULTS_DIR"
mkdir -p "$REPORTS_DIR"

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to run benchmark with proper timing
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
    
    for ((i=1; i<=iterations; i++)); do
        # Use time command for accurate measurement
        if command_exists time; then
            # Use GNU time format
            local time_output
            time_output=$({ time -p "$executable" >/dev/null 2>&1; } 2>&1)
            local real_time
            real_time=$(echo "$time_output" | grep real | awk '{print $2}')
            
            if [ -n "$real_time" ] && [ "$(echo "$real_time > 0" | bc -l 2>/dev/null || echo "1")" -eq 1 ]; then
                times+=("$real_time")
                print_info "  Iteration $i: $real_time seconds"
            else
                print_warning "  Iteration $i: failed to measure time"
                times+=("0.001")  # Default small value
            fi
        else
            # Fallback to basic timing
            local start_time
            start_time=$(date +%s.%N)
            "$executable" >/dev/null 2>&1
            local end_time
            end_time=$(date +%s.%N)
            local time_taken
            time_taken=$(echo "$end_time - $start_time" | bc -l 2>/dev/null || echo "0.001")
            times+=("$time_taken")
            print_info "  Iteration $i: $time_taken seconds"
        fi
    done
    
    # Calculate statistics using awk for precision
    local avg_time
    avg_time=$(awk 'BEGIN {sum=0; count=0} {sum+=$1; count++} END {if(count>0) print sum/count; else print 0}' <<< "$(printf '%s\n' "${times[@]}")")
    
    local std_dev=0
    if [ ${#times[@]} -gt 1 ]; then
        std_dev=$(awk -v avg="$avg_time" 'BEGIN {sum=0; count=0} {diff=$1-avg; sum+=diff*diff; count++} END {if(count>0) print sqrt(sum/count); else print 0}' <<< "$(printf '%s\n' "${times[@]}")")
    fi
    
    # Format the times array as string
    local times_str
    printf -v times_str '%s ' "${times[@]}"
    times_str=${times_str% }  # Remove trailing space
    
    echo "$name|$avg_time|$std_dev|$times_str"
    return 0
}

# Function to analyze LLVM IR files
analyze_ir_files() {
    print_info "Running analysis scripts..."
    print_info "Starting LLVM IR Analysis..."
    
    local analysis_script="$PROJECT_ROOT/src/analysis_scripts/analyze_ir.py"
    local report_file="$RESULTS_DIR/ir_analysis_report.txt"
    
    if [ -f "$analysis_script" ]; then
        print_info "Generating comprehensive LLVM IR analysis report..."
        python3 "$analysis_script" > "$report_file" 2>/dev/null || {
            print_warning "Python analysis failed, using basic analysis"
            perform_basic_ir_analysis "$report_file"
        }
    else
        print_warning "IR analysis script not found, using basic analysis"
        perform_basic_ir_analysis "$report_file"
    fi
    
    print_success "Comprehensive report saved to: $report_file"
}

# Function for basic IR analysis
perform_basic_ir_analysis() {
    local report_file=$1
    
    {
        echo "LLVM IR Analysis Report"
        echo "Generated: $(date)"
        echo "========================================"
        echo ""
        
        for category in baseline optimized custom; do
            ir_dir="$PROJECT_ROOT/ir_files/$category"
            if [ -d "$ir_dir" ]; then
                echo "$(echo $category | tr '[:lower:]' '[:upper:]') IR FILES:"
                echo "======================"
                for ir_file in "$ir_dir"/*.ll; do
                    if [ -f "$ir_file" ]; then
                        echo "File: $(basename "$ir_file")"
                        echo "  Lines: $(wc -l < "$ir_file" 2>/dev/null || echo "N/A")"
                        echo "  Functions: $(grep -c "define.*@.*(" "$ir_file" 2>/dev/null || echo "0")"
                        echo "  Basic Blocks: $(grep -c "^[a-zA-Z0-9._]*:" "$ir_file" 2>/dev/null || echo "0")"
                        echo "  Instructions: $(grep -c "^[[:space:]]*[a-z][a-z]*" "$ir_file" 2>/dev/null || echo "0")"
                        echo "  Memory Ops: $(grep -c "load\\|store\\|alloca" "$ir_file" 2>/dev/null || echo "0")"
                        echo "  Arithmetic Ops: $(grep -c "add\\|sub\\|mul\\|div\\|fadd\\|fsub\\|fmul\\|fdiv" "$ir_file" 2>/dev/null || echo "0")"
                        echo ""
                    fi
                done
            fi
        done
    } > "$report_file"
}

# Function to generate performance comparison
generate_performance_report() {
    local results_file=$1
    shift
    local benchmark_data=("$@")
    
    local report_file="$RESULTS_DIR/performance_report_$(date +%Y%m%d_%H%M%S).txt"
    
    {
        echo "========================================"
        echo "LLVM Optimization Project - Benchmark Results"
        echo "========================================"
        echo "Generated: $(date)"
        echo ""
        echo "PERFORMANCE RESULTS:"
        echo "===================="
        
        # Display all results
        for data in "${benchmark_data[@]}"; do
            IFS='|' read -r name avg_time std_dev times <<< "$data"
            if (( $(echo "$avg_time >= 0.001" | bc -l) )); then
                printf "%-15s: %.3f seconds (± %.3f)\n" "$name" "$avg_time" "$std_dev"
            else
                printf "%-15s: %.6f seconds (± %.6f)\n" "$name" "$avg_time" "$std_dev"
            fi
        done
        
        echo ""
        echo "PERFORMANCE COMPARISON:"
        echo "======================="
        
        # Find baseline time for comparison
        local baseline_time=0
        for data in "${benchmark_data[@]}"; do
            IFS='|' read -r name avg_time std_dev times <<< "$data"
            if [[ "$name" == *"O0"* ]] || [[ "$name" == "baseline" ]]; then
                baseline_time=$avg_time
                break
            fi
        done
        
        # If no O0 found, use the first one
        if (( $(echo "$baseline_time == 0" | bc -l) )); then
            IFS='|' read -r name baseline_time std_dev times <<< "${benchmark_data[0]}"
        fi
        
        # Calculate speedups
        for data in "${benchmark_data[@]}"; do
            IFS='|' read -r name avg_time std_dev times <<< "$data"
            if (( $(echo "$baseline_time > 0 && $avg_time > 0" | bc -l) )) && [[ "$name" != *"O0"* ]]; then
                local speedup
                speedup=$(echo "scale=2; $baseline_time / $avg_time" | bc -l)
                local improvement
                improvement=$(echo "scale=1; (1 - $avg_time / $baseline_time) * 100" | bc -l)
                
                if (( $(echo "$speedup > 1.05" | bc -l) )); then
                    printf "%-15s: %.2fx speedup (%.1f%% faster)\n" "$name" "$speedup" "$improvement"
                elif (( $(echo "$speedup < 0.95" | bc -l) )); then
                    printf "%-15s: %.2fx slowdown (%.1f%% slower)\n" "$name" "$speedup" "$improvement"
                else
                    printf "%-15s: similar performance (%.1f%% difference)\n" "$name" "$improvement"
                fi
            fi
        done
        
        echo ""
        echo "DETAILED TIMINGS:"
        echo "================="
        for data in "${benchmark_data[@]}"; do
            IFS='|' read -r name avg_time std_dev times <<< "$data"
            echo "$name: $times"
        done
        
    } > "$report_file"
    
    print_success "Performance report saved to: $report_file"
    echo "$report_file"
}

# Main benchmark execution
print_info "========================================"
print_info "LLVM Optimization Project - Benchmarks"
print_info "========================================"

print_info "Testing available executables..."
echo ""

# Array to store benchmark results
declare -a benchmark_results

# Test different optimization levels of the benchmark
EXECUTABLES=(
    "benchmark_matrix:O0_baseline"
    "benchmark_matrix_O2:O2_optimized" 
    "benchmark_matrix_O3:O3_optimized"
    "custom_opt_exec:custom_pass"
    "optimized_exec:hand_optimized"
    "baseline_exec:original_baseline"
)

for exec_pair in "${EXECUTABLES[@]}"; do
    IFS=':' read -r exec_file category <<< "$exec_pair"
    executable="$BUILD_DIR/executables/$exec_file"
    
    if [ -f "$executable" ]; then
        print_info "=== Testing $category ==="
        result=$(run_benchmark "$executable" "$category" 3)
        
        if [ $? -eq 0 ]; then
            benchmark_results+=("$result")
            print_success "Completed $category benchmark"
        else
            print_error "Failed to benchmark $category"
        fi
        echo ""
    else
        print_warning "Executable not found: $executable"
    fi
done

# Generate performance report
if [ ${#benchmark_results[@]} -gt 0 ]; then
    print_info "========================================"
    print_info "BENCHMARK RESULTS"
    print_info "========================================"
    
    # Display results
    for result in "${benchmark_results[@]}"; do
        IFS='|' read -r name avg_time std_dev times <<< "$result"
        if (( $(echo "$avg_time >= 0.001" | bc -l) )); then
            printf "%-15s: %.3f seconds (± %.3f)\n" "$name" "$avg_time" "$std_dev"
        else
            printf "%-15s: %.6f seconds (± %.6f)\n" "$name" "$avg_time" "$std_dev"
        fi
    done
    
    echo ""
    print_info "PERFORMANCE COMPARISON:"
    print_info "-----------------------"
    
    # Save detailed results
    report_file=$(generate_performance_report "$RESULTS_DIR/results_$(date +%Y%m%d_%H%M%S).txt" "${benchmark_results[@]}")
    
    # Run IR analysis
    analyze_ir_files
    
    print_success "Benchmark completed successfully!"
    print_info "Reports saved to: $RESULTS_DIR"
    
    # Display key findings from IR analysis
    if [ -f "$RESULTS_DIR/ir_analysis_report.txt" ]; then
        echo ""
        print_info "Key Findings:"
        print_info "-------------"
        # Show first few relevant lines
        grep -A 3 -B 1 "BASELINE\\|OPTIMIZED\\|CUSTOM.*ll:" "$RESULTS_DIR/ir_analysis_report.txt" | head -20
    fi
    
else
    print_error "No benchmark results collected!"
    exit 1
fi
