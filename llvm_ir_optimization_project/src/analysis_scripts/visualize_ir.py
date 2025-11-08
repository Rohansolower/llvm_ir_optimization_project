#!/usr/bin/env python3
import os
import json
import matplotlib.pyplot as plt
import numpy as np
import seaborn as sns
from pathlib import Path
import pandas as pd

class IRVisualizer:
    def __init__(self, project_root):
        self.project_root = Path(project_root)
        self.results_dir = self.project_root / "results" / "graphs"
        self.data_dir = self.project_root / "results" / "performance_data"
        self.results_dir.mkdir(parents=True, exist_ok=True)
        
        # Set style for better plots
        plt.style.use('seaborn-v0_8')
        sns.set_palette("husl")
        
    def load_analysis_data(self):
        """Load the analysis data from JSON file"""
        json_path = self.data_dir / 'ir_analysis_detailed.json'
        if json_path.exists():
            with open(json_path, 'r') as f:
                return json.load(f)
        else:
            print("No analysis data found. Run analyze_ir.py first.")
            return None
    
    def create_instruction_comparison_chart(self):
        """Create bar chart comparing instruction counts across versions"""
        data = self.load_analysis_data()
        if not data:
            return
        
        summary = data['summary']
        
        # Prepare data for plotting
        categories = []
        instruction_counts = []
        memory_operations = []
        arithmetic_operations = []
        
        for category in ['baseline', 'optimized', 'custom']:
            if category in summary:
                for filename, stats in summary[category].items():
                    categories.append(f"{category}\n{filename}")
                    instruction_counts.append(stats['total_instructions'])
                    memory_operations.append(stats['memory_operations'])
                    arithmetic_operations.append(stats['arithmetic_operations'])
        
        # Create subplots
        fig, ((ax1, ax2), (ax3, ax4)) = plt.subplots(2, 2, figsize=(15, 10))
        fig.suptitle('LLVM IR Analysis - Instruction Comparison', fontsize=16, fontweight='bold')
        
        # Plot 1: Total instructions
        bars1 = ax1.bar(categories, instruction_counts, color='skyblue', alpha=0.7)
        ax1.set_title('Total Instructions')
        ax1.set_ylabel('Number of Instructions')
        ax1.tick_params(axis='x', rotation=45)
        self._add_value_labels(ax1, bars1)
        
        # Plot 2: Memory operations
        bars2 = ax2.bar(categories, memory_operations, color='lightcoral', alpha=0.7)
        ax2.set_title('Memory Operations (Load/Store)')
        ax2.set_ylabel('Number of Operations')
        ax2.tick_params(axis='x', rotation=45)
        self._add_value_labels(ax2, bars2)
        
        # Plot 3: Arithmetic operations
        bars3 = ax3.bar(categories, arithmetic_operations, color='lightgreen', alpha=0.7)
        ax3.set_title('Arithmetic Operations')
        ax3.set_ylabel('Number of Operations')
        ax3.tick_params(axis='x', rotation=45)
        self._add_value_labels(ax3, bars3)
        
        # Plot 4: Instruction mix for first baseline file
        if 'baseline' in summary:
            baseline_file = next(iter(summary['baseline'].keys()))
            baseline_stats = next(iter(summary['baseline'].values()))
            
            mix_data = {
                'Memory': baseline_stats['memory_operations'],
                'Arithmetic': baseline_stats['arithmetic_operations'],
                'Control Flow': baseline_stats['control_flow'],
                'Other': (baseline_stats['total_instructions'] - 
                         baseline_stats['memory_operations'] - 
                         baseline_stats['arithmetic_operations'] - 
                         baseline_stats['control_flow'])
            }
            
            colors = ['#ff9999', '#66b3ff', '#99ff99', '#ffcc99']
            ax4.pie([v for v in mix_data.values() if v > 0], 
                   labels=[k for k, v in mix_data.items() if v > 0],
                   autopct='%1.1f%%', startangle=90, colors=colors)
            ax4.set_title(f'Instruction Mix - {baseline_file}')
        
        plt.tight_layout()
        chart_path = self.results_dir / 'instruction_comparison.png'
        plt.savefig(chart_path, dpi=300, bbox_inches='tight')
        plt.close()
        
        print(f"Instruction comparison chart saved to: {chart_path}")
    
    def create_optimization_impact_chart(self):
        """Create chart showing optimization impact"""
        data = self.load_analysis_data()
        if not data or 'comparisons' not in data:
            return
        
        comparisons = data['comparisons']
        
        for comp_name, comparison in comparisons.items():
            # Filter significant changes
            significant_changes = {}
            for instr_type, data in comparison.items():
                if abs(data['percent_change']) > 5:  # Only changes > 5%
                    significant_changes[instr_type] = data['percent_change']
            
            if not significant_changes:
                continue
            
            # Create horizontal bar chart
            fig, ax = plt.subplots(figsize=(12, 8))
            
            instruction_types = list(significant_changes.keys())
            changes = list(significant_changes.values())
            
            colors = ['red' if x > 0 else 'green' for x in changes]
            bars = ax.barh(instruction_types, changes, color=colors, alpha=0.7)
            
            ax.set_xlabel('Percentage Change (%)')
            ax.set_title(f'Optimization Impact: {comp_name.replace("_", " ").title()}')
            ax.axvline(x=0, color='black', linestyle='-', alpha=0.3)
            
            # Add value labels
            for bar, change in zip(bars, changes):
                width = bar.get_width()
                label_x = width + (1 if width >= 0 else -1)
                ax.text(label_x, bar.get_y() + bar.get_height()/2, 
                       f'{change:.1f}%', ha='left' if width >= 0 else 'right', 
                       va='center', fontweight='bold')
            
            plt.tight_layout()
            chart_path = self.results_dir / f'optimization_impact_{comp_name}.png'
            plt.savefig(chart_path, dpi=300, bbox_inches='tight')
            plt.close()
            
            print(f"Optimization impact chart saved to: {chart_path}")
    
    def create_performance_correlation_chart(self):
        """Create chart correlating IR metrics with performance"""
        # This would ideally correlate with actual timing data
        try:
            timing_data = self._load_timing_data()
            if not timing_data:
                print("No timing data found for correlation analysis")
                return
        except:
            print("Could not load timing data")
            return
        
        data = self.load_analysis_data()
        if not data:
            return
        
        # Create correlation analysis
        metrics_data = []
        
        for category in ['baseline', 'optimized']:
            if category in data['summary']:
                for filename, stats in data['summary'][category].items():
                    # Find corresponding timing data
                    timing_key = f"{category}_exec"
                    if timing_key in timing_data:
                        metrics_data.append({
                            'category': category,
                            'filename': filename,
                            'instructions': stats['total_instructions'],
                            'memory_ops': stats['memory_operations'],
                            'arithmetic_ops': stats['arithmetic_operations'],
                            'execution_time': timing_data[timing_key]
                        })
        
        if len(metrics_data) < 2:
            print("Not enough data for correlation analysis")
            return
        
        df = pd.DataFrame(metrics_data)
        
        # Create correlation matrix
        numeric_cols = ['instructions', 'memory_ops', 'arithmetic_ops', 'execution_time']
        correlation_matrix = df[numeric_cols].corr()
        
        # Plot correlation heatmap
        fig, ax = plt.subplots(figsize=(8, 6))
        sns.heatmap(correlation_matrix, annot=True, cmap='coolwarm', center=0,
                   square=True, ax=ax)
        ax.set_title('Correlation: IR Metrics vs Execution Time')
        
        plt.tight_layout()
        chart_path = self.results_dir / 'performance_correlation.png'
        plt.savefig(chart_path, dpi=300, bbox_inches='tight')
        plt.close()
        
        print(f"Performance correlation chart saved to: {chart_path}")
    
    def create_loop_analysis_chart(self):
        """Create visualization for loop analysis"""
        data = self.load_analysis_data()
        if not data:
            return
        
        loop_data = {}
        
        for category in ['baseline', 'optimized']:
            if category in data['analysis_results']:
                for filename, analysis in data['analysis_results'][category].items():
                    loop_stats = analysis['loop_analysis']
                    loop_data[f"{category}_{filename}"] = {
                        'Loop Headers': loop_stats.get('loop_headers', 0),
                        'Loop Metadata': loop_stats.get('loop_metadata', 0),
                        'Nested Loops': loop_stats.get('nested_loops', 0),
                        'Vector Loops': loop_stats.get('vector_loops', 0)
                    }
        
        if not loop_data:
            return
        
        # Convert to DataFrame for easier plotting
        df = pd.DataFrame(loop_data).T
        
        # Create stacked bar chart
        fig, ax = plt.subplots(figsize=(12, 8))
        df.plot(kind='bar', stacked=True, ax=ax, colormap='viridis')
        
        ax.set_title('Loop Structure Analysis')
        ax.set_ylabel('Number of Loops')
        ax.set_xlabel('IR File')
        ax.tick_params(axis='x', rotation=45)
        ax.legend(title='Loop Types')
        
        plt.tight_layout()
        chart_path = self.results_dir / 'loop_analysis.png'
        plt.savefig(chart_path, dpi=300, bbox_inches='tight')
        plt.close()
        
        print(f"Loop analysis chart saved to: {chart_path}")
    
    def create_comprehensive_dashboard(self):
        """Create a comprehensive dashboard with all visualizations"""
        print("Creating comprehensive visualization dashboard...")
        
        # Create all individual charts
        self.create_instruction_comparison_chart()
        self.create_optimization_impact_chart()
        self.create_performance_correlation_chart()
        self.create_loop_analysis_chart()
        
        print("\nVisualization dashboard complete!")
        print(f"All charts saved to: {self.results_dir}/")
    
    def _add_value_labels(self, ax, bars):
        """Add value labels on bars"""
        for bar in bars:
            height = bar.get_height()
            ax.text(bar.get_x() + bar.get_width()/2., height,
                   f'{int(height)}', ha='center', va='bottom')
    
    def _load_timing_data(self):
        """Load timing data from performance results"""
        timing_path = self.data_dir / 'timing_results.txt'
        if not timing_path.exists():
            return None
        
        timing_data = {}
        with open(timing_path, 'r') as f:
            for line in f:
                if 'version:' in line.lower() and 'seconds' in line:
                    parts = line.split()
                    if len(parts) >= 2:
                        name = parts[0].lower()
                        for i, part in enumerate(parts):
                            if 'seconds' in part and i > 0:
                                try:
                                    time_val = float(parts[i-1])
                                    timing_data[name] = time_val
                                except ValueError:
                                    pass
        
        return timing_data

def main():
    project_root = Path(__file__).parent.parent.parent
    visualizer = IRVisualizer(project_root)
    
    print("Starting LLVM IR Visualization...")
    visualizer.create_comprehensive_dashboard()

if __name__ == "__main__":
    main()
