#!/usr/bin/env python3
import os
import re
import subprocess
import json
import statistics
from collections import defaultdict
from pathlib import Path

class IRAnalyzer:
    def __init__(self, project_root):
        self.project_root = Path(project_root)
        self.ir_dir = self.project_root / "ir_files"
        self.results_dir = self.project_root / "results" / "performance_data"
        self.results_dir.mkdir(parents=True, exist_ok=True)
        
    def count_instructions(self, ll_file):
        """Count different types of instructions in LLVM IR file"""
        with open(ll_file, 'r') as f:
            content = f.read()
        
        patterns = {
            'load': r'load[^,]*,',
            'store': r'store[^,]*,',
            'add': r'\badd\s+',
            'sub': r'\bsub\s+',
            'mul': r'\bmul\s+',
            'div': r'\bdiv\s+',
            'rem': r'\brem\s+',
            'and': r'\band\s+',
            'or': r'\bor\s+',
            'xor': r'\bxor\s+',
            'shl': r'\bshl\s+',
            'lshr': r'\blshr\s+',
            'ashr': r'\bashr\s+',
            'icmp': r'\bicmp\s+',
            'fcmp': r'\bfcmp\s+',
            'br': r'\bbr\s+',
            'switch': r'\bswitch\s+',
            'call': r'\bcall[^@]*@',
            'ret': r'\bret\s+',
            'alloca': r'\balloca\s+',
            'getelementptr': r'\bgetelementptr\s+',
            'phi': r'\bphi\s+',
            'select': r'\bselect\s+',
            'trunc': r'\btrunc\s+',
            'zext': r'\bzext\s+',
            'sext': r'\bsext\s+',
            'fptrunc': r'\bfptrunc\s+',
            'fpext': r'\bfpext\s+',
            'fptoui': r'\bfptoui\s+',
            'fptosi': r'\bfptosi\s+',
            'uitofp': r'\buitofp\s+',
            'sitofp': r'\bsitofp\s+',
            'ptrtoint': r'\bptrtoint\s+',
            'inttoptr': r'\binttoptr\s+',
            'bitcast': r'\bbitcast\s+'
        }
        
        counts = {}
        for instr, pattern in patterns.items():
            matches = re.findall(pattern, content, re.IGNORECASE)
            counts[instr] = len(matches)
        
        # Count basic blocks and functions
        counts['basic_blocks'] = len(re.findall(r'^\s*[^@]\w*:\s*$', content, re.MULTILINE))
        counts['functions'] = len(re.findall(r'define[^@]*@\w+\(', content))
        
        # Count total instructions (approximate)
        counts['total_instructions'] = sum(counts.values())
        
        return counts
    
    def analyze_loop_structure(self, ll_file):
        """Analyze loop structures in the IR"""
        with open(ll_file, 'r') as f:
            content = f.read()
        
        # Look for loop metadata and structures
        loop_analysis = {
            'loop_headers': len(re.findall(r';\s*loop:\s*header', content)),
            'loop_metadata': len(re.findall(r'!llvm.loop', content)),
            'nested_loops': len(re.findall(r'nested', content)),
            'vector_loops': len(re.findall(r'vector\.body', content)),
        }
        
        return loop_analysis
    
    def analyze_memory_patterns(self, ll_file):
        """Analyze memory access patterns"""
        with open(ll_file, 'r') as f:
            content = f.read()
        
        memory_analysis = {
            'array_accesses': len(re.findall(r'getelementptr.*\[.*x', content)),
            'struct_accesses': len(re.findall(r'getelementptr.*\{', content)),
            'global_vars': len(re.findall(r'@\w+ =', content)),
            'constant_loads': len(re.findall(r'load.*constant', content)),
        }
        
        return memory_analysis
    
    def get_function_stats(self, ll_file):
        """Get statistics about functions"""
        with open(ll_file, 'r') as f:
            content = f.read()
        
        # Extract function definitions
        function_pattern = r'define[^@]*@(\w+)\([^{]*\{([^}]*)\}'
        functions = {}
        
        for match in re.finditer(r'define[^@]*@(\w+)\([^{]*\{([^}]*)\}', content, re.DOTALL):
            func_name = match.group(1)
            func_body = match.group(2)
            
            # Count instructions in function
            instructions = len(re.findall(r'\s+\w+\s+', func_body))
            basic_blocks = len(re.findall(r'^\s*\w+:\s*$', func_body, re.MULTILINE))
            calls = len(re.findall(r'call[^@]*@', func_body))
            
            functions[func_name] = {
                'instructions': instructions,
                'basic_blocks': basic_blocks,
                'function_calls': calls
            }
        
        return functions
    
    def compare_ir_files(self, file1, file2):
        """Compare two IR files and report differences"""
        stats1 = self.count_instructions(file1)
        stats2 = self.count_instructions(file2)
        
        comparison = {}
        for key in set(stats1.keys()) | set(stats2.keys()):
            val1 = stats1.get(key, 0)
            val2 = stats2.get(key, 0)
            diff = val2 - val1
            percent_change = (diff / val1 * 100) if val1 != 0 else float('inf')
            
            comparison[key] = {
                'file1': val1,
                'file2': val2,
                'difference': diff,
                'percent_change': percent_change
            }
        
        return comparison
    
    def generate_comprehensive_report(self):
        """Generate a comprehensive analysis report for all IR files"""
        print("Generating comprehensive LLVM IR analysis report...")
        
        all_results = {}
        
        # Analyze all IR files in the project
        for category in ['baseline', 'optimized', 'custom']:
            category_dir = self.ir_dir / category
            if category_dir.exists():
                all_results[category] = {}
                for file_path in category_dir.glob('*.ll'):
                    print(f"Analyzing {file_path}...")
                    
                    analysis = {
                        'instruction_counts': self.count_instructions(file_path),
                        'loop_analysis': self.analyze_loop_structure(file_path),
                        'memory_analysis': self.analyze_memory_patterns(file_path),
                        'function_stats': self.get_function_stats(file_path)
                    }
                    
                    all_results[category][file_path.name] = analysis
        
        # Generate comparison reports
        comparisons = {}
        baseline_files = list((self.ir_dir / 'baseline').glob('*.ll'))
        optimized_files = list((self.ir_dir / 'optimized').glob('*.ll'))
        
        if baseline_files and optimized_files:
            comparisons['baseline_vs_optimized'] = self.compare_ir_files(
                baseline_files[0], optimized_files[0]
            )
        
        # Save detailed JSON report
        report_data = {
            'analysis_results': all_results,
            'comparisons': comparisons,
            'summary': self.generate_summary(all_results)
        }
        
        json_report_path = self.results_dir / 'ir_analysis_detailed.json'
        with open(json_report_path, 'w') as f:
            json.dump(report_data, f, indent=2)
        
        # Generate human-readable report
        self.generate_human_readable_report(report_data)
        
        return report_data
    
    def generate_summary(self, all_results):
        """Generate a summary of the analysis"""
        summary = {}
        
        for category, files in all_results.items():
            summary[category] = {}
            for filename, analysis in files.items():
                instr_counts = analysis['instruction_counts']
                summary[category][filename] = {
                    'total_instructions': instr_counts['total_instructions'],
                    'memory_operations': instr_counts['load'] + instr_counts['store'],
                    'arithmetic_operations': (instr_counts['add'] + instr_counts['sub'] + 
                                            instr_counts['mul'] + instr_counts['div']),
                    'control_flow': instr_counts['br'] + instr_counts['call'],
                    'basic_blocks': instr_counts['basic_blocks'],
                    'functions': instr_counts['functions']
                }
        
        return summary
    
    def generate_human_readable_report(self, report_data):
        """Generate a human-readable text report"""
        report_path = self.results_dir / 'ir_analysis_report.txt'
        
        with open(report_path, 'w') as f:
            f.write("LLVM IR Analysis Report\n")
            f.write("=" * 60 + "\n\n")
            
            # Summary section
            f.write("SUMMARY\n")
            f.write("-" * 30 + "\n")
            
            for category, files in report_data['summary'].items():
                f.write(f"\n{category.upper()}:\n")
                for filename, stats in files.items():
                    f.write(f"  {filename}:\n")
                    for stat_name, value in stats.items():
                        f.write(f"    {stat_name}: {value}\n")
            
            # Detailed comparison section
            f.write("\n\nCOMPARISONS\n")
            f.write("-" * 30 + "\n")
            
            for comp_name, comparison in report_data.get('comparisons', {}).items():
                f.write(f"\n{comp_name}:\n")
                f.write("  Instruction Type        File1    File2    Change    % Change\n")
                f.write("  --------------------   ------   ------   ------    --------\n")
                
                for instr_type, data in comparison.items():
                    if abs(data['difference']) > 0:  # Only show changes
                        f.write(f"  {instr_type:<20} {data['file1']:>6}   {data['file2']:>6}   {data['difference']:>6}   {data['percent_change']:>7.1f}%\n")
            
            # Optimization recommendations
            f.write("\n\nOPTIMIZATION RECOMMENDATIONS\n")
            f.write("-" * 40 + "\n")
            
            # Analyze and provide recommendations
            recommendations = self.generate_optimization_recommendations(report_data)
            for i, rec in enumerate(recommendations, 1):
                f.write(f"{i}. {rec}\n")
        
        print(f"Comprehensive report saved to: {report_path}")
    
    def generate_optimization_recommendations(self, report_data):
        """Generate optimization recommendations based on analysis"""
        recommendations = []
        
        # Analyze instruction mix
        baseline_data = next(iter(report_data['summary']['baseline'].values()))
        optimized_data = next(iter(report_data['summary']['optimized'].values()))
        
        # Check for high memory operations
        baseline_mem_ops = baseline_data['memory_operations']
        optimized_mem_ops = optimized_data['memory_operations']
        
        if baseline_mem_ops > 1000:
            recommendations.append(
                f"High memory operations ({baseline_mem_ops} ops). "
                "Consider cache blocking and loop tiling."
            )
        
        # Check for arithmetic intensity
        arith_ops = baseline_data['arithmetic_operations']
        mem_ops = baseline_data['memory_operations']
        if mem_ops > 0 and arith_ops / mem_ops < 1.0:
            recommendations.append(
                f"Low arithmetic intensity ({arith_ops/mem_ops:.2f} FLOPs/byte). "
                "Focus on memory optimizations."
            )
        
        # Check control flow complexity
        if baseline_data['control_flow'] > 100:
            recommendations.append(
                "Complex control flow. Consider loop unrolling and function inlining."
            )
        
        # Compare baseline vs optimized
        if 'baseline_vs_optimized' in report_data['comparisons']:
            comp = report_data['comparisons']['baseline_vs_optimized']
            
            if comp.get('mul', {}).get('percent_change', 0) < -10:
                recommendations.append(
                    "Multiplications reduced significantly. Strength reduction may have been applied."
                )
            
            if comp.get('total_instructions', {}).get('percent_change', 0) < -20:
                recommendations.append(
                    "Good instruction count reduction achieved through optimizations."
                )
        
        if not recommendations:
            recommendations.append("Code looks reasonably optimized. Focus on algorithm-level improvements.")
        
        return recommendations

def main():
    project_root = Path(__file__).parent.parent.parent
    analyzer = IRAnalyzer(project_root)
    
    print("Starting LLVM IR Analysis...")
    report_data = analyzer.generate_comprehensive_report()
    
    print("\nAnalysis Complete!")
    print(f"Reports saved to: {analyzer.results_dir}/")
    print("\nKey Findings:")
    
    # Print quick summary
    summary = report_data['summary']
    for category in ['baseline', 'optimized']:
        if category in summary:
            for filename, stats in summary[category].items():
                print(f"\n{category.upper()} - {filename}:")
                print(f"  Total Instructions: {stats['total_instructions']}")
                print(f"  Memory Operations: {stats['memory_operations']}")
                print(f"  Arithmetic Operations: {stats['arithmetic_operations']}")

if __name__ == "__main__":
    main()
