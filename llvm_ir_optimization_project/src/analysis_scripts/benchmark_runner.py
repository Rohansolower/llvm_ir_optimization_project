#!/usr/bin/env python3
import os
import subprocess
import time
import statistics
import json
import csv
from pathlib import Path
import matplotlib.pyplot as plt
import numpy as np

class BenchmarkRunner:
    def __init__(self, project_root):
        self.project_root = Path(project_root)
        self.executables_dir = self.project_root / "build" / "executables"
        self.results_dir = self.project_root / "results" / "performance_data"
        self.graphs_dir = self.project_root / "results" / "graphs"
        
        # Create directories if they don't exist
        self.results_dir.mkdir(parents=True, exist_ok=True)
        self.graphs_dir.mkdir(parents=True, exist_ok=True)
        
        # Benchmark configuration
        self.config = {
            'warmup_runs': 2,
            'measurement_runs': 5,
            'timeout_seconds': 300,  # 5 minutes timeout
            'executables': {
                'baseline': 'baseline_exec',
                'optimized': 'optimized_exec', 
                'custom': 'custom_opt_exec'
            }
        }
    
    def run_single_benchmark(self, exec_name, exec_path):
        """Run a single benchmark and return timing results"""
        print(f"  Running {exec_name}...")
        
        # Warmup runs
        for i in range(self.config['warmup_runs']):
            try:
                subprocess.run([exec_path], capture_output=True, timeout=self.config['timeout_seconds'])
            except subprocess.TimeoutExpired:
                print(f"    Warmup run {i+1} timed out")
                return None
            except Exception as e:
                print(f"    Warmup run {i+1} failed: {e}")
                return None
        
        # Measurement runs
        execution_times = []
        for i in range(self.config['measurement_runs']):
            try:
                start_time = time.time()
                result = subprocess.run([exec_path], capture_output=True, timeout=self.config['timeout_seconds'])
                end_time = time.time()
                
                if result.returncode == 0:
                    execution_time = end_time - start_time
                    execution_times.append(execution_time)
                    print(f"    Run {i+1}: {execution_time:.3f} seconds")
                else:
                    print(f"    Run {i+1} failed with return code {result.returncode}")
                    return None
                    
            except subprocess.TimeoutExpired:
                print(f"    Run {i+1} timed out")
                return None
            except Exception as e:
                print(f"    Run {i+1} failed: {e}")
                return None
        
        if execution_times:
            stats = {
                'times': execution_times,
                'mean': statistics.mean(execution_times),
                'median': statistics.median(execution_times),
                'stdev': statistics.stdev(execution_times) if len(execution_times) > 1 else 0,
                'min': min(execution_times),
                'max': max(execution_times)
            }
            return stats
        else:
            return None
    
    def run_all_benchmarks(self):
        """Run all benchmarks and collect results"""
        print("Starting comprehensive benchmark suite...")
        print(f"Configuration: {self.config['warmup_runs']} warmup, {self.config['measurement_runs']} measurement runs")
        
        results = {}
        
        for bench_name, exec_file in self.config['executables'].items():
            exec_path = self.executables_dir / exec_file
            
            if not exec_path.exists():
                print(f"Executable not found: {exec_path}")
                continue
            
            print(f"\nBenchmarking {bench_name}:")
            bench_results = self.run_single_benchmark(bench_name, exec_path)
            
            if bench_results:
                results[bench_name] = bench_results
                print(f"  ✓ Completed - Mean: {bench_results['mean']:.3f}s ± {bench_results['stdev']:.3f}s")
            else:
                print(f"  ✗ Failed")
        
        return results
    
    def analyze_benchmark_results(self, results):
        """Analyze benchmark results and calculate speedups"""
        if not results:
            return None
        
        analysis = {
            'raw_results': results,
            'comparisons': {},
            'summary': {}
        }
        
        # Calculate speedups relative to baseline
        if 'baseline' in results:
            baseline_time = results['baseline']['mean']
            
            for bench_name, bench_data in results.items():
                if bench_name != 'baseline':
                    speedup = baseline_time / bench_data['mean']
                    analysis['comparisons'][bench_name] = {
                        'speedup': speedup,
                        'time_reduction': (1 - bench_data['mean'] / baseline_time) * 100,
                        'absolute_time': bench_data['mean']
                    }
        
        # Generate summary statistics
        for bench_name, bench_data in results.items():
            analysis['summary'][bench_name] = {
                'mean_time': bench_data['mean'],
                'std_dev': bench_data['stdev'],
                'min_time': bench_data['min'],
                'max_time': bench_data['max'],
                'coefficient_of_variation': (bench_data['stdev'] / bench_data['mean']) * 100
            }
        
        return analysis
    
    def save_results(self, results, analysis):
        """Save benchmark results to files"""
        # Save raw results as JSON
        json_path = self.results_dir / 'benchmark_results.json'
        with open(json_path, 'w') as f:
            json.dump({
                'results': results,
                'analysis': analysis,
                'config': self.config
            }, f, indent=2)
        
        # Save summary as CSV
        csv_path = self.results_dir / 'benchmark_summary.csv'
        with open(csv_path, 'w', newline='') as f:
            writer = csv.writer(f)
            writer.writerow(['Benchmark', 'Mean Time (s)', 'Std Dev', 'Min Time', 'Max Time', 'Speedup'])
            
            for bench_name, bench_data in results.items():
                speedup = 1.0 if bench_name == 'baseline' else analysis['comparisons'].get(bench_name, {}).get('speedup', 1.0)
                writer.writerow([
                    bench_name,
                    f"{bench_data['mean']:.4f}",
                    f"{bench_data['stdev']:.4f}",
                    f"{bench_data['min']:.4f}",
                    f"{bench_data['max']:.4f}",
                    f"{speedup:.2f}x"
                ])
        
        # Save human-readable report
        report_path = self.results_dir / 'benchmark_report.txt'
        with open(report_path, 'w') as f:
            f.write("Matrix Multiplication Benchmark Results\n")
            f.write("=" * 50 + "\n\n")
            
            f.write("EXECUTION TIMES:\n")
            f.write("-" * 30 + "\n")
            for bench_name, bench_data in results.items():
                f.write(f"{bench_name:>12}: {bench_data['mean']:.3f}s ± {bench_data['stdev']:.3f}s "
                       f"(min: {bench_data['min']:.3f}s, max: {bench_data['max']:.3f}s)\n")
            
            f.write("\nPERFORMANCE COMPARISON:\n")
            f.write("-" * 30 + "\n")
            if 'baseline' in results:
                f.write(f"Baseline: {results['baseline']['mean']:.3f}s\n")
                for bench_name, comp_data in analysis.get('comparisons', {}).items():
                    f.write(f"{bench_name:>12}: {comp_data['speedup']:.2f}x speedup "
                           f"({comp_data['time_reduction']:.1f}% reduction)\n")
        
        print(f"\nResults saved to:")
        print(f"  JSON: {json_path}")
        print(f"  CSV: {csv_path}")
        print(f"  Report: {report_path}")
    
    def create_performance_charts(self, results, analysis):
        """Create performance visualization charts"""
        if not results:
            return
        
        # Create performance comparison chart
        fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(15, 6))
        
        # Chart 1: Execution times
        bench_names = list(results.keys())
        mean_times = [results[name]['mean'] for name in bench_names]
        std_devs = [results[name]['stdev'] for name in bench_names]
        
        bars = ax1.bar(bench_names, mean_times, yerr=std_devs, capsize=5, 
                      color=['red', 'green', 'blue'], alpha=0.7)
        ax1.set_title('Execution Time Comparison')
        ax1.set_ylabel('Time (seconds)')
        ax1.set_xlabel('Implementation')
        
        # Add value labels
        for bar, time_val in zip(bars, mean_times):
            height = bar.get_height()
            ax1.text(bar.get_x() + bar.get_width()/2., height + 0.01,
                   f'{time_val:.3f}s', ha='center', va='bottom')
        
        # Chart 2: Speedup comparison
        if 'baseline' in results and analysis.get('comparisons'):
            speedup_names = list(analysis['comparisons'].keys())
            speedups = [analysis['comparisons'][name]['speedup'] for name in speedup_names]
            
            bars2 = ax2.bar(speedup_names, speedups, color=['green', 'blue'], alpha=0.7)
            ax2.set_title('Speedup vs Baseline')
            ax2.set_ylabel('Speedup (x)')
            ax2.set_xlabel('Implementation')
            ax2.axhline(y=1.0, color='red', linestyle='--', alpha=0.5, label='Baseline')
            
            # Add value labels
            for bar, speedup in zip(bars2, speedups):
                height = bar.get_height()
                ax2.text(bar.get_x() + bar.get_width()/2., height + 0.05,
                       f'{speedup:.2f}x', ha='center', va='bottom')
            
            ax2.legend()
        
        plt.tight_layout()
        chart_path = self.graphs_dir / 'performance_comparison.png'
        plt.savefig(chart_path, dpi=300, bbox_inches='tight')
        plt.close()
        
        print(f"Performance chart saved to: {chart_path}")
    
    def run_comprehensive_analysis(self):
        """Run complete benchmark analysis"""
        print("=" * 60)
        print("LLVM IR Optimization Benchmark Suite")
        print("=" * 60)
        
        # Run benchmarks
        results = self.run_all_benchmarks()
        
        if not results:
            print("No successful benchmark runs. Exiting.")
            return
        
        # Analyze results
        analysis = self.analyze_benchmark_results(results)
        
        # Save results
        self.save_results(results, analysis)
        
        # Create visualizations
        self.create_performance_charts(results, analysis)
        
        # Print summary
        print("\n" + "=" * 60)
        print("BENCHMARK SUMMARY")
        print("=" * 60)
        
        if 'baseline' in results:
            print(f"Baseline performance: {results['baseline']['mean']:.3f}s")
            
            for bench_name, comp_data in analysis.get('comparisons', {}).items():
                print(f"{bench_name:>12}: {comp_data['speedup']:.2f}x speedup "
                      f"({comp_data['time_reduction']:.1f}% faster)")
        
        print(f"\nDetailed results available in: {self.results_dir}/")

def main():
    project_root = Path(__file__).parent.parent.parent
    runner = BenchmarkRunner(project_root)
    runner.run_comprehensive_analysis()

if __name__ == "__main__":
    main()
