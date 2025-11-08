#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <string.h>

#define LARGE_N 1024
#define BLOCK_SIZE 32

// Function declarations
void matrix_multiply_baseline(int A[LARGE_N][LARGE_N], int B[LARGE_N][LARGE_N], int C[LARGE_N][LARGE_N]);
void matrix_multiply_optimized(int A[LARGE_N][LARGE_N], int B[LARGE_N][LARGE_N], int C[LARGE_N][LARGE_N]);
void matrix_multiply_reordered(int A[LARGE_N][LARGE_N], int B[LARGE_N][LARGE_N], int C[LARGE_N][LARGE_N]);

// Baseline implementation
void matrix_multiply_baseline(int A[LARGE_N][LARGE_N], int B[LARGE_N][LARGE_N], int C[LARGE_N][LARGE_N]) {
    for (int i = 0; i < LARGE_N; i++) {
        for (int j = 0; j < LARGE_N; j++) {
            C[i][j] = 0;
            for (int k = 0; k < LARGE_N; k++) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }
}

// Optimized implementation with blocking
void matrix_multiply_optimized(int A[LARGE_N][LARGE_N], int B[LARGE_N][LARGE_N], int C[LARGE_N][LARGE_N]) {
    // Initialize output matrix
    for (int i = 0; i < LARGE_N; i++) {
        for (int j = 0; j < LARGE_N; j++) {
            C[i][j] = 0;
        }
    }
    
    // Blocked matrix multiplication
    for (int ii = 0; ii < LARGE_N; ii += BLOCK_SIZE) {
        for (int jj = 0; jj < LARGE_N; jj += BLOCK_SIZE) {
            for (int kk = 0; kk < LARGE_N; kk += BLOCK_SIZE) {
                for (int i = ii; i < ii + BLOCK_SIZE && i < LARGE_N; i++) {
                    for (int k = kk; k < kk + BLOCK_SIZE && k < LARGE_N; k++) {
                        int temp = A[i][k];
                        for (int j = jj; j < jj + BLOCK_SIZE && j < LARGE_N; j++) {
                            C[i][j] += temp * B[k][j];
                        }
                    }
                }
            }
        }
    }
}

// Loop reordered implementation
void matrix_multiply_reordered(int A[LARGE_N][LARGE_N], int B[LARGE_N][LARGE_N], int C[LARGE_N][LARGE_N]) {
    // Initialize output matrix
    for (int i = 0; i < LARGE_N; i++) {
        for (int j = 0; j < LARGE_N; j++) {
            C[i][j] = 0;
        }
    }
    
    // Reordered loops: i-k-j for better cache locality
    for (int i = 0; i < LARGE_N; i++) {
        for (int k = 0; k < LARGE_N; k++) {
            int temp = A[i][k];
            for (int j = 0; j < LARGE_N; j++) {
                C[i][j] += temp * B[k][j];
            }
        }
    }
}

// Initialize large matrix with random values
void initialize_large_matrix(int matrix[LARGE_N][LARGE_N]) {
    for (int i = 0; i < LARGE_N; i++) {
        for (int j = 0; j < LARGE_N; j++) {
            matrix[i][j] = rand() % 100;
        }
    }
}

// Verify two matrices are equal (sampling method for large matrices)
int matrices_equal_large(int A[LARGE_N][LARGE_N], int B[LARGE_N][LARGE_N]) {
    // Check diagonal elements
    for (int i = 0; i < LARGE_N; i++) {
        if (A[i][i] != B[i][i]) {
            printf("Diagonal mismatch at [%d][%d]: %d vs %d\n", i, i, A[i][i], B[i][i]);
            return 0;
        }
    }
    
    // Check random samples
    srand(42);
    for (int sample = 0; sample < 100; sample++) {
        int i = rand() % LARGE_N;
        int j = rand() % LARGE_N;
        if (A[i][j] != B[i][j]) {
            printf("Sample mismatch at [%d][%d]: %d vs %d\n", i, j, A[i][j], B[i][j]);
            return 0;
        }
    }
    
    return 1;
}

// Memory usage estimation
size_t estimate_memory_usage() {
    size_t matrix_size = LARGE_N * LARGE_N * sizeof(int);
    size_t total = matrix_size * 3; // A, B, C matrices
    return total;
}

// Performance test for large matrices
void test_performance_large() {
    printf("=== Large Matrix Performance Test ===\n");
    printf("Matrix size: %dx%d\n", LARGE_N, LARGE_N);
    printf("Block size: %dx%d\n", BLOCK_SIZE, BLOCK_SIZE);
    printf("Estimated memory usage: %.2f MB\n", estimate_memory_usage() / (1024.0 * 1024.0));
    printf("\n");
    
    // Allocate matrices
    int (*A)[LARGE_N] = malloc(LARGE_N * sizeof(*A));
    int (*B)[LARGE_N] = malloc(LARGE_N * sizeof(*B));
    int (*C_baseline)[LARGE_N] = malloc(LARGE_N * sizeof(*C_baseline));
    int (*C_optimized)[LARGE_N] = malloc(LARGE_N * sizeof(*C_optimized));
    int (*C_reordered)[LARGE_N] = malloc(LARGE_N * sizeof(*C_reordered));
    
    if (!A || !B || !C_baseline || !C_optimized || !C_reordered) {
        printf("Memory allocation failed!\n");
        return;
    }
    
    // Initialize matrices
    printf("Initializing matrices...\n");
    srand(time(NULL));
    for (int i = 0; i < LARGE_N; i++) {
        for (int j = 0; j < LARGE_N; j++) {
            A[i][j] = rand() % 100;
            B[i][j] = rand() % 100;
        }
    }
    
    // Warm-up run
    printf("Performing warm-up run...\n");
    matrix_multiply_baseline(A, B, C_baseline);
    
    // Performance measurement
    printf("Running performance measurements...\n");
    
    clock_t start, end;
    double times[3] = {0}; // baseline, optimized, reordered
    
    // Test baseline
    start = clock();
    matrix_multiply_baseline(A, B, C_baseline);
    end = clock();
    times[0] = ((double)(end - start)) / CLOCKS_PER_SEC;
    
    // Test optimized
    start = clock();
    matrix_multiply_optimized(A, B, C_optimized);
    end = clock();
    times[1] = ((double)(end - start)) / CLOCKS_PER_SEC;
    
    // Test reordered
    start = clock();
    matrix_multiply_reordered(A, B, C_reordered);
    end = clock();
    times[2] = ((double)(end - start)) / CLOCKS_PER_SEC;
    
    // Verify correctness
    printf("Verifying results...\n");
    int baseline_vs_optimized = matrices_equal_large(C_baseline, C_optimized);
    int baseline_vs_reordered = matrices_equal_large(C_baseline, C_reordered);
    
    // Print results
    printf("\n=== Performance Results ===\n");
    printf("Implementation    | Time (s)  | Speedup | Correct\n");
    printf("-----------------|-----------|---------|---------\n");
    printf("Baseline         | %8.3f  |   1.00x |     --\n", times[0]);
    printf("Optimized (block)| %8.3f  | %6.2fx |    %s\n", 
           times[1], times[0] / times[1], baseline_vs_optimized ? "✓" : "✗");
    printf("Reordered (i-k-j)| %8.3f  | %6.2fx |    %s\n", 
           times[2], times[0] / times[2], baseline_vs_reordered ? "✓" : "✗");
    
    // Analysis
    printf("\n=== Analysis ===\n");
    if (times[1] < times[0] && baseline_vs_optimized) {
        printf("✓ Blocking optimization effective: %.2fx speedup\n", times[0] / times[1]);
    }
    
    if (times[2] < times[0] && baseline_vs_reordered) {
        printf("✓ Loop reordering effective: %.2fx speedup\n", times[0] / times[2]);
    }
    
    // Best performing method
    if (baseline_vs_optimized && baseline_vs_reordered) {
        if (times[1] <= times[2]) {
            printf("★ Best method: Blocking optimization\n");
        } else {
            printf("★ Best method: Loop reordering\n");
        }
    }
    
    // Free memory
    free(A);
    free(B);
    free(C_baseline);
    free(C_optimized);
    free(C_reordered);
}

// Memory bandwidth test
void test_memory_bandwidth() {
    printf("\n=== Memory Bandwidth Estimation ===\n");
    
    // Theoretical memory operations
    long long memory_ops_baseline = (long long)LARGE_N * LARGE_N * LARGE_N * 3; // 2 loads + 1 store per inner loop
    long long memory_ops_optimized = (long long)LARGE_N * LARGE_N * LARGE_N * 2; // Better cache utilization
    
    printf("Theoretical memory operations:\n");
    printf("  Baseline:  %lld operations\n", memory_ops_baseline);
    printf("  Optimized: %lld operations\n", memory_ops_optimized);
    printf("  Reduction: %.1f%%\n", 
           (1.0 - (double)memory_ops_optimized / memory_ops_baseline) * 100);
}

// Cache behavior analysis
void test_cache_behavior() {
    printf("\n=== Cache Behavior Analysis ===\n");
    
    int cache_line_size = 64; // bytes (typical)
    int int_size = sizeof(int);
    int elements_per_cache_line = cache_line_size / int_size;
    
    printf("Cache line size: %d bytes\n", cache_line_size);
    printf("Elements per cache line: %d integers\n", elements_per_cache_line);
    
    // Cache misses analysis
    printf("Expected cache behavior:\n");
    printf("  Baseline: Poor spatial locality, many cache misses\n");
    printf("  Blocked:  Better locality within %dx%d blocks\n", BLOCK_SIZE, BLOCK_SIZE);
    printf("  Reordered: Improved temporal locality\n");
}

int main() {
    printf("=========================================\n");
    printf("Large Matrix Test Suite (%dx%d)\n", LARGE_N, LARGE_N);
    printf("=========================================\n\n");
    
    test_performance_large();
    test_memory_bandwidth();
    test_cache_behavior();
    
    printf("\n=========================================\n");
    printf("Large matrix tests completed!\n");
    printf("=========================================\n");
    
    return 0;
}
