#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <time.h>

#define TEST_SIZES 4
const int test_sizes[TEST_SIZES] = {32, 64, 128, 256};

// Function declarations for different implementations
void matrix_multiply_baseline(int n, int A[n][n], int B[n][n], int C[n][n]);
void matrix_multiply_optimized(int n, int A[n][n], int B[n][n], int C[n][n]);
void matrix_multiply_reordered(int n, int A[n][n], int B[n][n], int C[n][n]);

// Baseline implementation
void matrix_multiply_baseline(int n, int A[n][n], int B[n][n], int C[n][n]) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            C[i][j] = 0;
            for (int k = 0; k < n; k++) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }
}

// Optimized implementation with blocking
void matrix_multiply_optimized(int n, int A[n][n], int B[n][n], int C[n][n]) {
    int block_size = 32;
    if (n < block_size) block_size = 8;
    
    // Initialize output matrix
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            C[i][j] = 0;
        }
    }
    
    // Blocked matrix multiplication
    for (int ii = 0; ii < n; ii += block_size) {
        for (int jj = 0; jj < n; jj += block_size) {
            for (int kk = 0; kk < n; kk += block_size) {
                for (int i = ii; i < ii + block_size && i < n; i++) {
                    for (int k = kk; k < kk + block_size && k < n; k++) {
                        int temp = A[i][k];
                        for (int j = jj; j < jj + block_size && j < n; j++) {
                            C[i][j] += temp * B[k][j];
                        }
                    }
                }
            }
        }
    }
}

// Loop reordered implementation
void matrix_multiply_reordered(int n, int A[n][n], int B[n][n], int C[n][n]) {
    // Initialize output matrix
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            C[i][j] = 0;
        }
    }
    
    // Reordered loops: i-k-j for better cache locality
    for (int i = 0; i < n; i++) {
        for (int k = 0; k < n; k++) {
            int temp = A[i][k];
            for (int j = 0; j < n; j++) {
                C[i][j] += temp * B[k][j];
            }
        }
    }
}

// Initialize matrix with specific pattern
typedef enum {
    PATTERN_IDENTITY,
    PATTERN_SEQUENTIAL,
    PATTERN_CONSTANT,
    PATTERN_RANDOM
} MatrixPattern;

void initialize_matrix(int n, int matrix[n][n], MatrixPattern pattern, int seed) {
    srand(seed);
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            switch (pattern) {
                case PATTERN_IDENTITY:
                    matrix[i][j] = (i == j) ? 1 : 0;
                    break;
                case PATTERN_SEQUENTIAL:
                    matrix[i][j] = i * n + j;
                    break;
                case PATTERN_CONSTANT:
                    matrix[i][j] = 5; // Arbitrary constant
                    break;
                case PATTERN_RANDOM:
                    matrix[i][j] = rand() % 100;
                    break;
            }
        }
    }
}

// Compare two matrices with tolerance for floating point errors
int matrices_equal(int n, int A[n][n], int B[n][n]) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (A[i][j] != B[i][j]) {
                return 0;
            }
        }
    }
    return 1;
}

// Calculate maximum absolute difference
int max_absolute_difference(int n, int A[n][n], int B[n][n]) {
    int max_diff = 0;
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            int diff = abs(A[i][j] - B[i][j]);
            if (diff > max_diff) {
                max_diff = diff;
            }
        }
    }
    return max_diff;
}

// Test identity property: A × I = A
void test_identity_property(int n) {
    printf("  Testing identity property (A × I = A) for %dx%d...", n, n);
    
    int A[n][n], I[n][n], result[n][n];
    
    initialize_matrix(n, A, PATTERN_RANDOM, 42);
    initialize_matrix(n, I, PATTERN_IDENTITY, 0);
    
    matrix_multiply_baseline(n, A, I, result);
    
    if (matrices_equal(n, A, result)) {
        printf(" ✓ PASS\n");
    } else {
        printf(" ✗ FAIL\n");
    }
}

// Test zero property: A × 0 = 0
void test_zero_property(int n) {
    printf("  Testing zero property (A × 0 = 0) for %dx%d...", n, n);
    
    int A[n][n], zero[n][n], result[n][n];
    
    initialize_matrix(n, A, PATTERN_RANDOM, 42);
    initialize_matrix(n, zero, PATTERN_CONSTANT, 0);
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            zero[i][j] = 0;
        }
    }
    
    matrix_multiply_baseline(n, A, zero, result);
    
    int all_zero = 1;
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (result[i][j] != 0) {
                all_zero = 0;
                break;
            }
        }
    }
    
    if (all_zero) {
        printf(" ✓ PASS\n");
    } else {
        printf(" ✗ FAIL\n");
    }
}

// Test associativity: (A × B) × C = A × (B × C)
void test_associativity(int n) {
    printf("  Testing associativity for %dx%d...", n, n);
    
    int A[n][n], B[n][n], C[n][n];
    int left_result[n][n], right_result[n][n], temp[n][n];
    
    initialize_matrix(n, A, PATTERN_RANDOM, 1);
    initialize_matrix(n, B, PATTERN_RANDOM, 2);
    initialize_matrix(n, C, PATTERN_RANDOM, 3);
    
    // (A × B) × C
    matrix_multiply_baseline(n, A, B, temp);
    matrix_multiply_baseline(n, temp, C, left_result);
    
    // A × (B × C)
    matrix_multiply_baseline(n, B, C, temp);
    matrix_multiply_baseline(n, A, temp, right_result);
    
    if (matrices_equal(n, left_result, right_result)) {
        printf(" ✓ PASS\n");
    } else {
        printf(" ✗ FAIL\n");
        printf("    Max difference: %d\n", max_absolute_difference(n, left_result, right_result));
    }
}

// Test implementation consistency
void test_implementation_consistency(int n) {
    printf("  Testing implementation consistency for %dx%d...", n, n);
    
    int A[n][n], B[n][n];
    int result_baseline[n][n], result_optimized[n][n], result_reordered[n][n];
    
    initialize_matrix(n, A, PATTERN_RANDOM, 42);
    initialize_matrix(n, B, PATTERN_RANDOM, 43);
    
    matrix_multiply_baseline(n, A, B, result_baseline);
    matrix_multiply_optimized(n, A, B, result_optimized);
    matrix_multiply_reordered(n, A, B, result_reordered);
    
    int baseline_vs_optimized = matrices_equal(n, result_baseline, result_optimized);
    int baseline_vs_reordered = matrices_equal(n, result_baseline, result_reordered);
    
    if (baseline_vs_optimized && baseline_vs_reordered) {
        printf(" ✓ PASS\n");
    } else {
        printf(" ✗ FAIL\n");
        if (!baseline_vs_optimized) {
            printf("    Baseline vs Optimized: Max diff = %d\n", 
                   max_absolute_difference(n, result_baseline, result_optimized));
        }
        if (!baseline_vs_reordered) {
            printf("    Baseline vs Reordered: Max diff = %d\n", 
                   max_absolute_difference(n, result_baseline, result_reordered));
        }
    }
}

// Run all correctness tests for a given matrix size
void run_correctness_tests_for_size(int n) {
    printf("Testing matrix size %dx%d:\n", n, n);
    
    test_identity_property(n);
    test_zero_property(n);
    test_associativity(n);
    test_implementation_consistency(n);
    printf("\n");
}

// Performance validation
void validate_performance() {
    printf("=== Performance Validation ===\n");
    
    for (int i = 0; i < TEST_SIZES; i++) {
        int n = test_sizes[i];
        printf("Size %dx%d:\n", n, n);
        
        // Allocate matrices
        int (*A)[n] = malloc(n * sizeof(*A));
        int (*B)[n] = malloc(n * sizeof(*B));
        int (*C1)[n] = malloc(n * sizeof(*C1));
        int (*C2)[n] = malloc(n * sizeof(*C2));
        
        if (!A || !B || !C1 || !C2) {
            printf("  Memory allocation failed\n");
            continue;
        }
        
        initialize_matrix(n, A, PATTERN_RANDOM, 100 + i);
        initialize_matrix(n, B, PATTERN_RANDOM, 200 + i);
        
        clock_t start, end;
        double time1, time2;
        
        // Measure baseline
        start = clock();
        matrix_multiply_baseline(n, A, B, C1);
        end = clock();
        time1 = ((double)(end - start)) / CLOCKS_PER_SEC;
        
        // Measure optimized
        start = clock();
        matrix_multiply_optimized(n, A, B, C2);
        end = clock();
        time2 = ((double)(end - start)) / CLOCKS_PER_SEC;
        
        // Verify correctness
        int correct = matrices_equal(n, C1, C2);
        
        printf("  Baseline: %.4fs, Optimized: %.4fs, Speedup: %.2fx, Correct: %s\n",
               time1, time2, time1 / time2, correct ? "✓" : "✗");
        
        free(A);
        free(B);
        free(C1);
        free(C2);
    }
    printf("\n");
}

int main() {
    printf("=========================================\n");
    printf("Matrix Multiplication Correctness Tests\n");
    printf("=========================================\n\n");
    
    printf("Testing mathematical properties:\n");
    printf("================================\n");
    for (int i = 0; i < TEST_SIZES; i++) {
        run_correctness_tests_for_size(test_sizes[i]);
    }
    
    validate_performance();
    
    printf("All correctness tests completed\n");
    printf("All correctness tests completed\n");
}
