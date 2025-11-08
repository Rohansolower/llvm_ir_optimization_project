#!/usr/bin/env python3
"""
Comprehensive Validation Script for LLVM Matrix Optimization Project
Performs correctness verification, performance analysis, and result validation
"""

import os
import sys
import subprocess
import json
import time
import statistics
import matplotlib.pyplot as plt
import numpy as np
from pathlib import Path
import csv

class MatrixValidation:
    def __init__(self, project_root):
        self.project_root = Path(project_root)
        self.results_dir = self.project_root / "results" / "validation"
        self.results_dir.mkdir(parents=True, exist_ok=True)
        
        # Test configurations
        self.test_configs = {
            'small': {'size': 64, 'runs': 10},
            'medium': {'size': 256, 'runs': 5},
            'large': {'size': 512, 'runs': 3}
        }
        
        # Implementation names
        self.implementations = ['baseline', 'optimized', 'reordered']
        
    def compile_test_programs(self):
        """Compile all test programs"""
        print("Compiling test programs...")
        
        compile_commands = [
            f"gcc -O0 tests/test_matrices/small_test.c -o tests/test_matrices/small_test -lm",
            f"gcc -O2 tests/test_matrices/small_test.c -o tests/test_matrices/small_test_O2 -lm",
            f"gcc -O0 tests/test_matrices/large_test.c -o tests/test_matrices/large_test -lm",
            f"gcc -O2 tests/test_matrices/large_test.c -o tests/test_matrices/large_test_O2 -lm",
            f"gcc -O0 tests/validation/test_correctness.c -o tests/validation/test_correctness -lm",
            f"gcc -O2 tests/validation/test_correctness.c -o tests/validation/test_correctness_O2 -lm"
        ]
        
        for cmd in compile_commands:
            try:
                result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
                if result.returncode != 0:
                    print(f"Compilation failed for: {cmd}")
                    print(f"Error: {result.stderr}")
                else:
                    print(f"✓ Compiled: {cmd.split()[-1]}")
            except Exception as e:
                print(f"Error compiling {cmd}: {e}")
    
    def run_correctness_tests(self):
        """Run mathematical correctness tests"""
        print("\n" + "="*60)
        print("RUNNING MATHEMATICAL CORRECTNESS TESTS")
        print("="*60)
        
        test_program = "tests/validation/test_correctness"
        if not os.path.exists(test_program):
            test_program += "_O2"
        
        try:
            result = subprocess.run([f"./{test_program}"], capture_output=True, text=True)
            print("Correctness Test Output:")
            print(result.stdout)
            
            if result.stderr:
                print("Errors:")
                print(result.stderr)
            
            # Save results
            with open(self.results_dir / "correctness_results.txt", "w") as f:
                f.write(result.stdout)
                if result.stderr:
                    f.write("\nErrors:\n")
                    f.write(result.stderr)
            
            return result.returncode == 0
        except Exception as e:
            print(f"Error running correctness tests: {e}")
            return False
    
    def run_small_tests(self):
        """Run small matrix tests"""
        print("\n" + "="*60)
        print("RUNNING SMALL MATRIX TESTS")
        print("="*60)
        
        test_program = "tests/test_matrices/small_test"
        if not os.path.exists(test_program):
            test_program += "_O2"
        
        try:
            result = subprocess.run([f"./{test_program}"], capture_output=True, text=True)
            print("Small Test Output:")
            print(result.stdout)
            
            # Save results
            with open(self.results_dir / "small_test_results.txt", "w") as f:
                f.write(result.stdout)
            
            return result.returncode == 0
        except Exception as e:
            print(f"Error running small tests: {e}")
            return False
    
    def run_large_tests(self):
        """Run large matrix tests"""
        print("\n" + "="*60)
        print("RUNNING LARGE MATRIX TESTS")
        print("="*60)
        
        test_program = "tests/test_matrices/large_test"
        if not os.path.exists(test_program):
            test_program += "_O2"
        
        try:
            result = subprocess.run([f"./{test_program}"], capture_output=True, text=True)
            print("Large Test Output:")
            print(result.stdout)
            
            # Save results
            with open(self.results_dir / "large_test_results.txt", "w") as f:
                f.write(result.stdout)
            
            return result.returncode == 0
        except Exception as e:
            print(f"Error running large tests: {e}")
            return False
    
    def analyze_ir_files(self):
        """Analyze LLVM IR files for optimization metrics"""
        print("\n" + "="*60)
        print("ANALYZING LLVM IR FILES")
        print("="*60)
        
        ir_analysis = {}
        ir_dir = self.project_root / "ir_files"
        
        for category in ['baseline', 'optimized', 'custom']:
            category_dir = ir_dir / category
            if category_dir.exists():
                ir_analysis[category] = {}
                for ir_file in category_dir.glob("*.ll"):
                    analysis = self.analyze_single_ir_file(ir_file)
                    ir_analysis[category][ir_file.name] = analysis
                    print(f"✓ Analyzed: {category}/{ir_file.name}")
        
        # Save IR analysis
        with open(self.results_dir / "ir_analysis.json", "w") as f:
            json.dump(ir_analysis, f, indent=2)
        
        return ir_analysis
    
    def analyze_single_ir_file(self, ir_file_path):
        """Analyze a single LLVM IR file"""
        try:
            with open(ir_file_path, 'r') as f:
                content = f.read()
            
            analysis = {
                'total_lines': len(content.splitlines()),
                'functions': len([line for line in content.splitlines() if 'define' in line and '@' in line]),
                'basic_blocks': len([line for line in content.splitlines() if line.strip().endswith(':')]),
                'instructions': {
                    'load': content.count(' load '),
                    'store': content.count(' store '),
                    'add': content.count(' add '),
                    'mul': content.count(' mul '),
                    'br': content.count(' br '),
                    'call': content.count(' call '),
                    'getelementptr': content.count(' getelementptr ')
                },
                'loops': content.count('llvm.loop'),
                'metadata': content.count('!llvm.')
            }
            
            analysis['total_instructions'] = sum(analysis['instructions'].values())
            
            return analysis
        except Exception as e:
            print(f"Error analyzing {ir_file_path}: {e}")
            return {}
    
    def generate_optimization_report(self, ir_analysis):
        """Generate optimization effectiveness report"""
        print("\n" + "="*60)
        print("GENERATING OPTIMIZATION REPORT")
        print("="*60)
        
        report = {
            'summary': {},
            'comparisons': {},
            'recommendations': []
        }
        
        # Compare baseline vs optimized
        if 'baseline' in ir_analysis and 'optimized' in ir_analysis:
            baseline_file = next(iter(ir_analysis['baseline'].values()))
            optimized_file = next(iter(ir_analysis['optimized'].values()))
            
            comparison = self.compare_ir_analyses(baseline_file, optimized_file)
            report['comparisons']['baseline_vs_optimized'] = comparison
            
            print("Baseline vs Optimized Comparison:")
            for metric, data in comparison.items():
                if isinstance(data, dict) and 'improvement' in data:
                    print(f"  {metric}: {data['improvement']:.1f}%")
        
        # Compare baseline vs custom
        if 'baseline' in ir_analysis and 'custom' in ir_analysis:
            baseline_file = next(iter(ir_analysis['baseline'].values()))
            custom_file = next(iter(ir_analysis['custom'].values()))
            
            comparison = self.compare_ir_analyses(baseline_file, custom_file)
            report['comparisons']['baseline_vs_custom'] = comparison
        
        # Generate recommendations
        report['recommendations'] = self.generate_recommendations(ir_analysis)
        
        # Save report
        with open(self.results_dir / "optimization_report.json", "w") as f:
            json.dump(report, f, indent=2)
        
        # Print recommendations
        print("\nOptimization Recommendations:")
        for i, rec in enumerate(report['recommendations'], 1):
            print(f"{i}. {rec}")
        
        return report
    
    def compare_ir_analyses(self, analysis1, analysis2):
        """Compare two IR analyses"""
        comparison = {}
        
        for key in analysis1:
            if key in analysis2 and isinstance(analysis1[key], (int, float)):
                val1 = analysis1[key]
                val2 = analysis2[key]
                if val1 > 0:
                    improvement = ((val1 - val2) / val1) * 100
                    comparison[key] = {
                        'before': val1,
                        'after': val2,
                        'improvement': improvement
                    }
        
        return comparison
    
    def generate_recommendations(self, ir_analysis):
        """Generate optimization recommendations based on analysis"""
        recommendations = []
        
        if 'baseline' in ir_analysis and 'optimized' in ir_analysis:
            baseline = next(iter(ir_analysis['baseline'].values()))
            optimized = next(iter(ir_analysis['optimized'].values()))
            
            # Check instruction count reduction
            if 'total_instructions' in baseline and 'total_instructions' in optimized:
                reduction = ((baseline['total_instructions'] - optimized['total_instructions']) / 
                           baseline['total_instructions'] * 100)
                if reduction > 0:
                    recommendations.append(f"Instruction count reduced by {reduction:.1f}% - good optimization")
                else:
                    recommendations.append("Consider more aggressive optimization passes")
            
            # Check memory operations
            if 'instructions' in baseline and 'instructions' in optimized:
                baseline_mem = baseline['instructions'].get('load', 0) + baseline['instructions'].get('store', 0)
                optimized_mem = optimized['instructions'].get('load', 0) + optimized['instructions'].get('store', 0)
                
                if optimized_mem < baseline_mem:
                    reduction = ((baseline_mem - optimized_mem) / baseline_mem * 100)
                    recommendations.append(f"Memory operations reduced by {reduction:.1f}% - good cache optimization")
                else:
                    recommendations.append("Focus on reducing memory operations through better caching")
        
        # General recommendations
        recommendations.extend([
            "Consider loop unrolling for small, tight loops",
            "Apply vectorization for SIMD optimizations",
            "Use profile-guided optimization for better performance",
            "Experiment with different block sizes for cache optimization"
        ])
        
        return recommendations
    
    def create_validation_dashboard(self):
        """Create a comprehensive validation dashboard"""
        print("\n" + "="*60)
        print("CREATING VALIDATION DASHBOARD")
        print("="*60)
        
        # Collect all results
        dashboard_data = {
            'timestamp': time.strftime('%Y-%m-%d %H:%M:%S'),
            'test_results': {},
            'performance_metrics': {},
            'optimization_effectiveness': {}
        }
        
        # Read test results
        test_files = {
            'correctness': 'correctness_results.txt',
            'small_tests': 'small_test_results.txt',
            'large_tests': 'large_test_results.txt'
        }
        
        for test_name, filename in test_files.items():
            file_path = self.results_dir / filename
            if file_path.exists():
                with open(file_path, 'r') as f:
                    dashboard_data['test_results'][test_name] = f.read()
        
        # Read IR analysis
        ir_analysis_path = self.results_dir / "ir_analysis.json"
        if ir_analysis_path.exists():
            with open(ir_analysis_path, 'r') as f:
                dashboard_data['ir_analysis'] = json.load(f)
        
        # Read optimization report
        report_path = self.results_dir / "optimization_report.json"
        if report_path.exists():
            with open(report_path, 'r') as f:
                dashboard_data['optimization_report'] = json.load(f)
        
        # Save dashboard
        with open(self.results_dir / "validation_dashboard.json", "w") as f:
            json.dump(dashboard_data, f, indent=2)
        
        # Generate summary report
        self.generate_summary_report(dashboard_data)
        
        return dashboard_data
    
    def generate_summary_report(self, dashboard_data):
        """Generate a human-readable summary report"""
        print("\n" + "="*60)
        print("VALIDATION SUMMARY REPORT")
        print("="*60)
        
        summary_path = self.results_dir / "validation_summary.txt"
        
        with open(summary_path, "w") as f:
            f.write("LLVM Matrix Optimization Validation Summary\n")
            f.write("=" * 50 + "\n\n")
            
            f.write(f"Validation performed at: {dashboard_data['timestamp']}\n\n")
            
            # Test status
            f.write("TEST STATUS:\n")
            f.write("-" * 20 + "\n")
            for test_name in ['correctness', 'small_tests', 'large_tests']:
                if test_name in dashboard_data['test_results']:
                    f.write(f"✓ {test_name.upper()}: COMPLETED\n")
                else:
                    f.write(f"✗ {test_name.upper()}: FAILED/MISSING\n")
            
            f.write("\n")
            
            # Optimization effectiveness
            if 'optimization_report' in dashboard_data:
                f.write("OPTIMIZATION EFFECTIVENESS:\n")
                f.write("-" * 30 + "\n")
                
                report = dashboard_data['optimization_report']
                if 'comparisons' in report:
                    for comp_name, comparison in report['comparisons'].items():
                        f.write(f"\n{comp_name.replace('_', ' ').title()}:\n")
                        for metric, data in comparison.items():
                            if isinstance(data, dict) and 'improvement' in data:
                                f.write(f"  {metric}: {data['improvement']:+.1f}% improvement\n")
            
            # Key findings
            f.write("\nKEY FINDINGS:\n")
            f.write("-" * 15 + "\n")
            
            # Analyze test results for key findings
            key_findings = self.extract_key_findings(dashboard_data)
            for finding in key_findings:
                f.write(f"• {finding}\n")
            
            f.write("\nCONCLUSION:\n")
            f.write("-" * 11 + "\n")
            
            if len(key_findings) > 0 and any('✓' in finding for finding in key_findings):
                f.write("Optimization project is generally successful with measurable improvements.\n")
            else:
                f.write("Optimization project requires further work and analysis.\n")
        
        print(f"Summary report saved to: {summary_path}")
        
        # Print key findings to console
        print("\nKey Findings:")
        key_findings = self.extract_key_findings(dashboard_data)
        for finding in key_findings:
            print(f"  {finding}")
    
    def extract_key_findings(self, dashboard_data):
        """Extract key findings from validation data"""
        findings = []
        
        # Check test completion
        completed_tests = sum(1 for test in ['correctness', 'small_tests', 'large_tests'] 
                            if test in dashboard_data['test_results'])
        findings.append(f"Completed {completed_tests}/3 major test suites")
        
        # Check optimization effectiveness
        if 'optimization_report' in dashboard_data:
            report = dashboard_data['optimization_report']
            if 'comparisons' in report and 'baseline_vs_optimized' in report['comparisons']:
                comp = report['comparisons']['baseline_vs_optimized']
                if 'total_instructions' in comp:
                    improvement = comp['total_instructions']['improvement']
                    if improvement > 0:
                        findings.append(f"✓ Instruction count reduced by {improvement:.1f}%")
                    else:
                        findings.append(f"✗ No reduction in instruction count")
        
        # Check for performance improvements
        if 'test_results' in dashboard_data and 'large_tests' in dashboard_data['test_results']:
            content = dashboard_data['test_results']['large_tests']
            if 'Speedup:' in content:
                findings.append("✓ Performance speedup detected in large matrix tests")
        
        return findings
    
    def run_comprehensive_validation(self):
        """Run comprehensive validation suite"""
        print("Starting Comprehensive Validation...")
        print("="*60)
        
        # Step 1: Compile test programs
        self.compile_test_programs()
        
        # Step 2: Run correctness tests
        correctness_passed = self.run_correctness_tests()
        
        # Step 3: Run small matrix tests
        small_tests_passed = self.run_small_tests()
        
        # Step 4: Run large matrix tests
        large_tests_passed = self.run_large_tests()
        
        # Step 5: Analyze IR files
        ir_analysis = self.analyze_ir_files()
        
        # Step 6: Generate optimization report
        optimization_report = self.generate_optimization_report(ir_analysis)
        
        # Step 7: Create validation dashboard
        dashboard = self.create_validation_dashboard()
        
        # Final summary
        print("\n" + "="*60)
        print("VALIDATION COMPLETE")
        print("="*60)
        
        print(f"✓ Correctness Tests: {'PASSED' if correctness_passed else 'FAILED'}")
        print(f"✓ Small Matrix Tests: {'PASSED' if small_tests_passed else 'FAILED'}")
        print(f"✓ Large Matrix Tests: {'PASSED' if large_tests_passed else 'FAILED'}")
        print(f"✓ IR Analysis: COMPLETED")
        print(f"✓ Optimization Report: GENERATED")
        print(f"✓ Validation Dashboard: CREATED")
        
        print(f"\nResults saved to: {self.results_dir}/")
        
        # Overall status
        if correctness_passed and small_tests_passed and large_tests_passed:
            print("\n🎉 ALL VALIDATION TESTS PASSED! 🎉")
            return True
        else:
            print("\n⚠️  Some tests failed. Check individual results for details.")
            return False

def main():
    """Main function to run validation"""
    project_root = Path(__file__).parent.parent.parent
    
    validator = MatrixValidation(project_root)
    
    try:
        success = validator.run_comprehensive_validation()
        sys.exit(0 if success else 1)
    except KeyboardInterrupt:
        print("\nValidation interrupted by user")
        sys.exit(1)
    except Exception as e:
        print(f"Validation failed with error: {e}")
        sys.exit(1)

if __name__ == "__main__":
    main()
