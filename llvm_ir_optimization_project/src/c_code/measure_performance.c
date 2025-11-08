#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <string.h>

// Test different matrix sizes
#define SMALL_N 256
#define MEDIUM_N 512
#define LARGE_N 1024

// Use MEDIUM_N for default testing
#define N MEDIUM_N

// Function declarations
void matrix_multiply_baseline(int A[N][N], int B[N][N], int C[N][N]);
void matrix_multiply_optimized(int A[N][N], int B[N][N], int C[N][N]);
void matrix_multiply_reordered(int A[N][N], int B[N][N], int C[N][N]);

// Baseline implementation
void matrix_multiply_baseline(int A[N][N], int B[N][N], int C[N][N]) {
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            C[i][j] = 0;
            for (int k = 0; k < N; k++) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }
}

// Optimized implementation with blocking
#define BLOCK_SIZE 32
void matrix_multiply_optimized(int A[N][N], int B[N][N], int C[N][N]) {
    // Initialize output matrix
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            C[i][j] = 0;
        }
    }
    
    // Blocked matrix multiplication
    for (int ii = 0; ii < N; ii += BLOCK_SIZE) {
        for (int jj = 0; jj < N; jj += BLOCK_SIZE) {
            for (int kk = 0; kk < N; kk += BLOCK_SIZE) {
                for (int i = ii; i < ii + BLOCK_SIZE && i < N; i++) {
                    for (int k = kk; k < kk + BLOCK_SIZE && k < N; k++) {
                        int temp = A[i][k];
                        for (int j = jj; j < jj + BLOCK_SIZE && j < N; j++) {
                            C[i][j] += temp * B[k][j];
                        }
                    }
                }
            }
        }
    }
}

// Loop reordered implementation
void matrix_multiply_reordered(int A[N][N], int B[N][N], int C[N][N]) {
    // Initialize output matrix
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            C[i][j] = 0;
        }
    }
    
    // Reordered loops: i-k-j for better cache locality
    for (int i = 0; i < N; i++) {
        for (int k = 0; k < N; k++) {
            int temp = A[i][k];
            for (int j = 0; j < N; j++) {
                C[i][j] += temp * B[k][j];
            }
        }
    }
}

// Initialize matrix with random values
void initialize_matrix(int matrix[N][N]) {
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            matrix[i][j] = rand() % 100;
        }
    }
}

// Verify that two matrices are equal
int verify_results(int C1[N][N], int C2[N][N]) {
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            if (C1[i][j] != C2[i][j]) {
                printf("Mismatch at [%d][%d]: %d vs %d\n", i, j, C1[i][j], C2[i][j]);
                return 0;
            }
        }
    }
    return 1;
}

// Measure execution time of a matrix multiplication function
double measure_execution_time(void (*func)(int[N][N], int[N][N], int[N][N]), 
                             int A[N][N], int B[N][N], int C[N][N], 
                             int warmup_runs, int measure_runs) {
    // Warmup runs to avoid cold start effects
    for (int i = 0; i < warmup_runs; i++) {
        func(A, B, C);
    }
    
    // Actual measurement
    clock_t total_time = 0;
    for (int i = 0; i < measure_runs; i++) {
        clock_t start = clock();
        func(A, B, C);
        clock_t end = clock();
        total_time += (end - start);
    }
    
    return ((double)total_time) / CLOCKS_PER_SEC / measure_runs;
}

// Run comprehensive performance tests
void run_performance_tests() {
    int A[N][N], B[N][N], C_baseline[N][N], C_optimized[N][N], C_reordered[N][N];
    
    printf("=== Matrix Multiplication Performance Analysis ===\n");
    printf("Matrix size: %dx%d\n", N, N);
    printf("Block size: %dx%d\n", BLOCK_SIZE, BLOCK_SIZE);
    printf("Test configuration: 1 warmup run, 3 measurement runs\n\n");
    
    // Initialize matrices
    printf("Initializing matrices with random data...\n");
    srand(42);  // Fixed seed for reproducible results
    initialize_matrix(A);
    initialize_matrix(B);
    
    // Test configurations
    struct TestConfig {
        const char *name;
        void (*function)(int[N][N], int[N][N], int[N][N]);
        double time_taken;
        int verified;
    } tests[] = {
        {"Baseline (ijk order)", matrix_multiply_baseline, 0.0, 0},
        {"Optimized (blocked)", matrix_multiply_optimized, 0.0, 0},
        {"Reordered (ikj order)", matrix_multiply_reordered, 0.0, 0}
    };
    
    int num_tests = sizeof(tests) / sizeof(tests[0]);
    
    // Run performance measurements
    printf("Running performance measurements...\n");
    for (int i = 0; i < num_tests; i++) {
        printf("Testing %s... ", tests[i].name);
        fflush(stdout);
        
        tests[i].time_taken = measure_execution_time(tests[i].function, A, B, 
                                                   i == 0 ? C_baseline : 
                                                   (i == 1 ? C_optimized : C_reordered), 
                                                   1, 3);
        
        printf("Time: %.3f seconds\n", tests[i].time_taken);
    }
    
    // Verify correctness
    printf("\nVerifying results correctness...\n");
    tests[0].verified = 1;  // Baseline is reference
    
    // Compare optimized with baseline
    if (verify_results(C_baseline, C_optimized)) {
        tests[1].verified = 1;
        printf("✓ Optimized version produces correct results\n");
    } else {
        tests[1].verified = 0;
        printf("✗ Optimized version has incorrect results!\n");
    }
    
    // Compare reordered with baseline
    if (verify_results(C_baseline, C_reordered)) {
        tests[2].verified = 1;
        printf("✓ Reordered version produces correct results\n");
    } else {
        tests[2].verified = 0;
        printf("✗ Reordered version has incorrect results!\n");
    }
    
    // Calculate and display speedup
    printf("\n=== Performance Results ===\n");
    printf("%-25s %12s %10s %8s\n", "Implementation", "Time (s)", "Speedup", "Status");
    printf("%-25s %12s %10s %8s\n", "-------------", "--------", "-------", "------");
    
    for (int i = 0; i < num_tests; i++) {
        double speedup = tests[0].time_taken / tests[i].time_taken;
        const char *status = tests[i].verified ? "PASS" : "FAIL";
        printf("%-25s %12.3f %10.2fx %8s\n", 
               tests[i].name, tests[i].time_taken, speedup, status);
    }
    
    // Save results to file
    FILE *results_file = fopen("results/performance_data/timing_results.txt", "w");
    if (results_file) {
        fprintf(results_file, "Matrix Multiplication Performance Results\n");
        fprintf(results_file, "==========================================\n\n");
        fprintf(results_file, "Matrix size: %dx%d\n", N, N);
        fprintf(results_file, "Block size: %dx%d\n\n", BLOCK_SIZE, BLOCK_SIZE);
        
        fprintf(results_file, "%-25s %12s %10s %8s\n", "Implementation", "Time (s)", "Speedup", "Status");
        fprintf(results_file, "%-25s %12s %10s %8s\n", "-------------", "--------", "-------", "------");
        
        for (int i = 0; i < num_tests; i++) {
            double speedup = tests[0].time_taken / tests[i].time_taken;
            const char *status = tests[i].verified ? "PASS" : "FAIL";
            fprintf(results_file, "%-25s %12.3f %10.2fx %8s\n", 
                   tests[i].name, tests[i].time_taken, speedup, status);
        }
        
        fclose(results_file);
        printf("\nDetailed results saved to: results/performance_data/timing_results.txt\n");
    }
    
    // Additional analysis
    printf("\n=== Optimization Analysis ===\n");
    double baseline_time = tests[0].time_taken;
    double optimized_time = tests[1].time_taken;
    double reordered_time = tests[2].time_taken;
    
    if (tests[1].verified) {
        printf("Blocking optimization speedup: %.2fx\n", baseline_time / optimized_time);
    }
    if (tests[2].verified) {
        printf("Loop reordering speedup: %.2fx\n", baseline_time / reordered_time);
    }
    
    printf("\nBest performing implementation: ");
    if (tests[1].verified && optimized_time <= reordered_time) {
        printf("Blocked version (%.2fx faster than baseline)\n", baseline_time / optimized_time);
    } else if (tests[2].verified) {
        printf("Reordered version (%.2fx faster than baseline)\n", baseline_time / reordered_time);
    } else {
        printf("Baseline (no optimizations verified)\n");
    }
}

int main() {
    run_performance_tests();
    return 0;
}
