#!/bin/bash

# LLVM IR Optimization Project - Environment Setup Script
# This script sets up the development environment for the LLVM optimization project

set -e  # Exit on any error

PROJECT_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
echo "Project root: $PROJECT_ROOT"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running on Linux
if [[ "$OSTYPE" != "linux-gnu"* ]]; then
    print_warning "This script is optimized for Linux. Other operating systems may require adjustments."
fi

# Check for package manager
if command -v apt-get &> /dev/null; then
    PACKAGE_MANAGER="apt-get"
    INSTALL_CMD="sudo apt-get install -y"
elif command -v yum &> /dev/null; then
    PACKAGE_MANAGER="yum"
    INSTALL_CMD="sudo yum install -y"
elif command -v dnf &> /dev/null; then
    PACKAGE_MANAGER="dnf"
    INSTALL_CMD="sudo dnf install -y"
else
    print_error "Unsupported package manager. Please install dependencies manually."
    exit 1
fi

print_info "Detected package manager: $PACKAGE_MANAGER"

# Update package lists
print_info "Updating package lists..."
sudo $PACKAGE_MANAGER update

# Install essential build tools
print_info "Installing essential build tools..."
$INSTALL_CMD build-essential cmake git wget curl

# Install LLVM and Clang
print_info "Installing LLVM and Clang..."
$INSTALL_CMD clang llvm llvm-dev libclang-dev

# Install Python and required packages
print_info "Installing Python and analysis tools..."
$INSTALL_CMD python3 python3-pip python3-venv

# Install visualization tools
print_info "Installing visualization libraries..."
$INSTALL_CMD python3-matplotlib python3-numpy python3-pandas

# Create necessary directories
print_info "Creating project directory structure..."
mkdir -p $PROJECT_ROOT/{build,ir_files,results,src/{c_code,llvm_passes,analysis_scripts}}
mkdir -p $PROJECT_ROOT/build/{objects,shared_libs,executables}
mkdir -p $PROJECT_ROOT/ir_files/{baseline,optimized,custom}
mkdir -p $PROJECT_ROOT/results/{performance_data,graphs,reports,validation}

# Set up Python virtual environment
print_info "Setting up Python virtual environment..."
python3 -m venv $PROJECT_ROOT/venv
source $PROJECT_ROOT/venv/bin/activate

print_info "Installing Python dependencies..."
pip install --upgrade pip
pip install matplotlib numpy pandas seaborn

# Verify installations
print_info "Verifying installations..."

check_tool() {
    if command -v $1 &> /dev/null; then
        print_success "$1: $(command -v $1)"
        return 0
    else
        print_error "$1: NOT FOUND"
        return 1
    fi
}

tools=("clang" "llvm-config" "opt" "python3" "cmake")
all_tools_ok=true

for tool in "${tools[@]}"; do
    if ! check_tool $tool; then
        all_tools_ok=false
    fi
done

# Check LLVM version
if command -v llvm-config &> /dev/null; then
    LLVM_VERSION=$(llvm-config --version)
    print_success "LLVM version: $LLVM_VERSION"
else
    print_error "LLVM not properly installed"
    all_tools_ok=false
fi

# Set environment variables
print_info "Setting environment variables..."

# Create environment setup file
cat > $PROJECT_ROOT/.project_env << EOF
# LLVM Optimization Project Environment Variables
export LLVM_OPT_PROJECT_ROOT="$PROJECT_ROOT"
export PATH="\$PATH:$PROJECT_ROOT/scripts"
export PYTHONPATH="$PROJECT_ROOT/src/analysis_scripts:\$PYTHONPATH"

# LLVM configuration
export LLVM_CONFIG=$(which llvm-config)

# Add to PATH for easy access
export PATH="\$PATH:$PROJECT_ROOT/build/executables"

# Python virtual environment
export VIRTUAL_ENV="$PROJECT_ROOT/venv"
export PATH="\$VIRTUAL_ENV/bin:\$PATH"
EOF

# Make scripts executable
print_info "Making scripts executable..."
chmod +x $PROJECT_ROOT/scripts/*.sh
chmod +x $PROJECT_ROOT/src/analysis_scripts/*.py

# Create a simple test to verify setup
print_info "Creating verification test..."
cat > $PROJECT_ROOT/verify_setup.cpp << 'EOF'
#include <iostream>

int main() {
    std::cout << "LLVM Optimization Project Setup Verified!" << std::endl;
    std::cout << "C++ compiler is working correctly." << std::endl;
    return 0;
}
EOF

clang++ -o $PROJECT_ROOT/verify_setup $PROJECT_ROOT/verify_setup.cpp
$PROJECT_ROOT/verify_setup
rm $PROJECT_ROOT/verify_setup $PROJECT_ROOT/verify_setup.cpp

if $all_tools_ok; then
    print_success "Environment setup completed successfully!"
    print_info "To activate the environment in your current shell, run:"
    echo "  source $PROJECT_ROOT/.project_env"
    echo ""
    print_info "Next steps:"
    echo "  1. Run './scripts/build_project.sh' to build the project"
    echo "  2. Run './scripts/run_benchmarks.sh' to execute benchmarks"
    echo "  3. Run the validation script: 'python3 tests/validation/validation_script.py'"
else
    print_warning "Some tools are missing. Please install them manually and re-run this script."
    exit 1
fi
