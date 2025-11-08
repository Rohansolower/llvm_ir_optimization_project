#!/bin/bash

# LLVM IR Optimization Project - Clean Script
# This script cleans build artifacts while preserving source code and results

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

# Function to confirm action
confirm_action() {
    local message=$1
    local default=$2
    
    while true; do
        if [ "$default" = "y" ]; then
            read -p "$message [Y/n] " response
            response=${response:-y}
        else
            read -p "$message [y/N] " response
            response=${response:-n}
        fi
        
        case "$response" in
            [Yy]* ) return 0;;
            [Nn]* ) return 1;;
            * ) echo "Please answer yes or no.";;
        esac
    done
}

# Clean build artifacts
clean_build_artifacts() {
    print_info "Cleaning build artifacts..."
    
    if [ -d "$PROJECT_ROOT/build" ]; then
        print_info "Removing build directory..."
        rm -rf "$PROJECT_ROOT/build"
        print_success "Build directory removed"
    else
        print_info "Build directory not found"
    fi
}

# Clean IR files
clean_ir_files() {
    print_info "Cleaning generated IR files..."
    
    if [ -d "$PROJECT_ROOT/ir_files" ]; then
        # Remove generated IR files but keep directory structure
        find "$PROJECT_ROOT/ir_files" -name "*.ll" -type f -delete
        print_success "IR files removed"
        
        # Recreate directory structure
        mkdir -p "$PROJECT_ROOT/ir_files"/{baseline,optimized,custom}
        print_success "IR directory structure maintained"
    else
        print_info "IR files directory not found"
    fi
}

# Clean results (with option to preserve)
clean_results() {
    local preserve_results=$1
    
    if [ "$preserve_results" = true ]; then
        print_info "Preserving results in $PROJECT_ROOT/results/"
        return 0
    fi
    
    print_info "Cleaning results directory..."
    
    if [ -d "$PROJECT_ROOT/results" ]; then
        # Remove contents but keep directory structure
        find "$PROJECT_ROOT/results" -mindepth 1 -delete
        print_success "Results cleaned"
        
        # Recreate directory structure
        mkdir -p "$PROJECT_ROOT/results"/{performance_data,graphs,reports,validation}
        print_success "Results directory structure maintained"
    else
        print_info "Results directory not found"
    fi
}

# Clean Python cache and virtual environment
clean_python_artifacts() {
    print_info "Cleaning Python artifacts..."
    
    # Remove Python cache files
    find "$PROJECT_ROOT" -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
    find "$PROJECT_ROOT" -name "*.pyc" -type f -delete 2>/dev/null || true
    find "$PROJECT_ROOT" -name "*.pyo" -type f -delete 2>/dev/null || true
    find "$PROJECT_ROOT" -name ".pytest_cache" -type d -exec rm -rf {} + 2>/dev/null || true
    
    print_success "Python cache files removed"
    
    # Option to remove virtual environment
    if [ -d "$PROJECT_ROOT/venv" ]; then
        if confirm_action "Remove Python virtual environment?" "n"; then
            rm -rf "$PROJECT_ROOT/venv"
            print_success "Virtual environment removed"
        else
            print_info "Preserving virtual environment"
        fi
    fi
}

# Clean backup and temporary files
clean_temp_files() {
    print_info "Cleaning temporary files..."
    
    # Remove common backup files
    find "$PROJECT_ROOT" -name "*~" -type f -delete 2>/dev/null || true
    find "$PROJECT_ROOT" -name "*.bak" -type f -delete 2>/dev/null || true
    find "$PROJECT_ROOT" -name "*.tmp" -type f -delete 2>/dev/null || true
    
    # Remove specific temporary files
    local temp_files=(
        ".project_env"
        "verify_setup"
        "verify_setup.cpp"
    )
    
    for file in "${temp_files[@]}"; do
        if [ -f "$PROJECT_ROOT/$file" ]; then
            rm -f "$PROJECT_ROOT/$file"
        fi
    done
    
    print_success "Temporary files removed"
}

# Display disk usage before and after
show_disk_usage() {
    if command -v du &> /dev/null; then
        local usage=$(du -sh "$PROJECT_ROOT" 2>/dev/null | cut -f1)
        print_info "Project directory size: $usage"
    fi
}

# Main clean function
main_clean() {
    local preserve_results=false
    
    echo "========================================"
    echo "LLVM Optimization Project - Clean Script"
    echo "========================================"
    echo ""
    
    # Show initial disk usage
    print_info "Current project status:"
    show_disk_usage
    echo ""
    
    # Ask about preserving results
    if confirm_action "Preserve benchmark and analysis results?" "y"; then
        preserve_results=true
        print_info "Results will be preserved"
    else
        print_info "Results will be removed"
    fi
    echo ""
    
    # Confirm clean operation
    if ! confirm_action "Proceed with cleaning? This will remove build artifacts and generated files." "n"; then
        print_info "Clean operation cancelled"
        exit 0
    fi
    echo ""
    
    # Perform cleaning operations
    clean_build_artifacts
    echo ""
    
    clean_ir_files
    echo ""
    
    clean_results "$preserve_results"
    echo ""
    
    clean_python_artifacts
    echo ""
    
    clean_temp_files
    echo ""
    
    # Show final disk usage
    print_info "Cleanup completed. Final project status:"
    show_disk_usage
    echo ""
    
    print_success "Project cleaned successfully!"
    print_info ""
    print_info "To rebuild the project:"
    print_info "  1. Run './scripts/build_project.sh'"
    print_info "  2. Run './scripts/run_benchmarks.sh'"
    print_info ""
    print_info "Source code and configuration files are preserved."
}

# Quick clean function (non-interactive)
quick_clean() {
    print_info "Performing quick clean..."
    
    clean_build_artifacts
    clean_ir_files
    clean_python_artifacts
    clean_temp_files
    
    print_success "Quick clean completed!"
}

# Full clean function (removes everything except source)
full_clean() {
    print_info "Performing full clean..."
    
    clean_build_artifacts
    clean_ir_files
    clean_results false  # Don't preserve results
    clean_python_artifacts
    clean_temp_files
    
    # Remove environment file
    if [ -f "$PROJECT_ROOT/.project_env" ]; then
        rm -f "$PROJECT_ROOT/.project_env"
    fi
    
    print_success "Full clean completed! Project is back to initial state."
}

# Show usage information
show_usage() {
    echo "Usage: $0 [OPTION]"
    echo "Clean the LLVM Optimization Project"
    echo ""
    echo "Options:"
    echo "  -q, --quick     Quick clean (non-interactive, preserves results)"
    echo "  -f, --full      Full clean (removes all generated files)"
    echo "  -h, --help      Show this help message"
    echo ""
    echo "Without options, runs interactive clean with prompts."
}

# Parse command line arguments
case "${1:-}" in
    -q|--quick)
        quick_clean
        ;;
    -f|--full)
        if confirm_action "Perform full clean? This will remove ALL generated files including results." "n"; then
            full_clean
        else
            print_info "Full clean cancelled"
        fi
        ;;
    -h|--help)
        show_usage
        ;;
    "")
        main_clean
        ;;
    *)
        echo "Unknown option: $1"
        show_usage
        exit 1
        ;;
esac
