#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <time.h>

#define SMALL_N 64
#define BLOCK_SIZE 8

// Function declarations
void matrix_multiply_baseline(int A[SMALL_N][SMALL_N], int B[SMALL_N][SMALL_N], int C[SMALL_N][SMALL_N]);
void matrix_multiply_optimized(int A[SMALL_N][SMALL_N], int B[SMALL_N][SMALL_N], int C[SMALL_N][SMALL_N]);
void matrix_multiply_reordered(int A[SMALL_N][SMALL_N], int B[SMALL_N][SMALL_N], int C[SMALL_N][SMALL_N]);

// Baseline implementation
void matrix_multiply_baseline(int A[SMALL_N][SMALL_N], int B[SMALL_N][SMALL_N], int C[SMALL_N][SMALL_N]) {
    for (int i = 0; i < SMALL_N; i++) {
        for (int j = 0; j < SMALL_N; j++) {
            C[i][j] = 0;
            for (int k = 0; k < SMALL_N; k++) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }
}

// Optimized implementation with blocking
void matrix_multiply_optimized(int A[SMALL_N][SMALL_N], int B[SMALL_N][SMALL_N], int C[SMALL_N][SMALL_N]) {
    // Initialize output matrix
    for (int i = 0; i < SMALL_N; i++) {
        for (int j = 0; j < SMALL_N; j++) {
            C[i][j] = 0;
        }
    }
    
    // Blocked matrix multiplication
    for (int ii = 0; ii < SMALL_N; ii += BLOCK_SIZE) {
        for (int jj = 0; jj < SMALL_N; jj += BLOCK_SIZE) {
            for (int kk = 0; kk < SMALL_N; kk += BLOCK_SIZE) {
                for (int i = ii; i < ii + BLOCK_SIZE && i < SMALL_N; i++) {
                    for (int k = kk; k < kk + BLOCK_SIZE && k < SMALL_N; k++) {
                        int temp = A[i][k];
                        for (int j = jj; j < jj + BLOCK_SIZE && j < SMALL_N; j++) {
                            C[i][j] += temp * B[k][j];
                        }
                    }
                }
            }
        }
    }
}

// Loop reordered implementation
void matrix_multiply_reordered(int A[SMALL_N][SMALL_N], int B[SMALL_N][SMALL_N], int C[SMALL_N][SMALL_N]) {
    // Initialize output matrix
    for (int i = 0; i < SMALL_N; i++) {
        for (int j = 0; j < SMALL_N; j++) {
            C[i][j] = 0;
        }
    }
    
    // Reordered loops: i-k-j for better cache locality
    for (int i = 0; i < SMALL_N; i++) {
        for (int k = 0; k < SMALL_N; k++) {
            int temp = A[i][k];
            for (int j = 0; j < SMALL_N; j++) {
                C[i][j] += temp * B[k][j];
            }
        }
    }
}

// Initialize matrix with predictable pattern for testing
void initialize_matrix_pattern(int matrix[SMALL_N][SMALL_N], int pattern_type) {
    for (int i = 0; i < SMALL_N; i++) {
        for (int j = 0; j < SMALL_N; j++) {
            switch (pattern_type) {
                case 0: // Identity matrix
                    matrix[i][j] = (i == j) ? 1 : 0;
                    break;
                case 1: // Sequential values
                    matrix[i][j] = i * SMALL_N + j;
                    break;
                case 2: // Constant value
                    matrix[i][j] = 2;
                    break;
                case 3: // Random values (seeded)
                    matrix[i][j] = rand() % 10;
                    break;
                default:
                    matrix[i][j] = 0;
            }
        }
    }
}

// Print matrix for debugging
void print_matrix(int matrix[SMALL_N][SMALL_N], const char* name) {
    printf("Matrix %s:\n", name);
    for (int i = 0; i < 5; i++) { // Only print first 5x5
        for (int j = 0; j < 5; j++) {
            printf("%6d ", matrix[i][j]);
        }
        printf("...\n");
    }
    printf("...\n\n");
}

// Verify two matrices are equal
int matrices_equal(int A[SMALL_N][SMALL_N], int B[SMALL_N][SMALL_N]) {
    for (int i = 0; i < SMALL_N; i++) {
        for (int j = 0; j < SMALL_N; j++) {
            if (A[i][j] != B[i][j]) {
                printf("Mismatch at [%d][%d]: %d vs %d\n", i, j, A[i][j], B[i][j]);
                return 0;
            }
        }
    }
    return 1;
}

// Test identity matrix multiplication (A * I = A)
void test_identity() {
    printf("=== Test 1: Identity Matrix Multiplication ===\n");
    
    int A[SMALL_N][SMALL_N], I[SMALL_N][SMALL_N], result[SMALL_N][SMALL_N];
    
    // Initialize A with sequential values
    initialize_matrix_pattern(A, 1);
    // Initialize I as identity matrix
    initialize_matrix_pattern(I, 0);
    
    printf("Testing A * I = A...\n");
    matrix_multiply_baseline(A, I, result);
    
    if (matrices_equal(A, result)) {
        printf("✓ Identity test PASSED\n");
    } else {
        printf("✗ Identity test FAILED\n");
    }
    printf("\n");
}

// Test zero matrix multiplication (A * 0 = 0)
void test_zero_matrix() {
    printf("=== Test 2: Zero Matrix Multiplication ===\n");
    
    int A[SMALL_N][SMALL_N], zero[SMALL_N][SMALL_N], result[SMALL_N][SMALL_N];
    
    initialize_matrix_pattern(A, 1);
    initialize_matrix_pattern(zero, 0); // Actually identity, let's fix
    for (int i = 0; i < SMALL_N; i++) {
        for (int j = 0; j < SMALL_N; j++) {
            zero[i][j] = 0;
        }
    }
    
    printf("Testing A * Zero = Zero...\n");
    matrix_multiply_baseline(A, zero, result);
    
    int all_zero = 1;
    for (int i = 0; i < SMALL_N; i++) {
        for (int j = 0; j < SMALL_N; j++) {
            if (result[i][j] != 0) {
                all_zero = 0;
                break;
            }
        }
    }
    
    if (all_zero) {
        printf("✓ Zero matrix test PASSED\n");
    } else {
        printf("✗ Zero matrix test FAILED\n");
    }
    printf("\n");
}

// Test consistency between different implementations
void test_implementation_consistency() {
    printf("=== Test 3: Implementation Consistency ===\n");
    
    int A[SMALL_N][SMALL_N], B[SMALL_N][SMALL_N];
    int result_baseline[SMALL_N][SMALL_N], result_optimized[SMALL_N][SMALL_N], result_reordered[SMALL_N][SMALL_N];
    
    // Use random but seeded values for reproducibility
    srand(42);
    initialize_matrix_pattern(A, 3);
    initialize_matrix_pattern(B, 3);
    
    printf("Testing consistency between implementations...\n");
    
    matrix_multiply_baseline(A, B, result_baseline);
    matrix_multiply_optimized(A, B, result_optimized);
    matrix_multiply_reordered(A, B, result_reordered);
    
    int consistent = 1;
    
    if (!matrices_equal(result_baseline, result_optimized)) {
        printf("✗ Baseline vs Optimized: INCONSISTENT\n");
        consistent = 0;
    } else {
        printf("✓ Baseline vs Optimized: CONSISTENT\n");
    }
    
    if (!matrices_equal(result_baseline, result_reordered)) {
        printf("✗ Baseline vs Reordered: INCONSISTENT\n");
        consistent = 0;
    } else {
        printf("✓ Baseline vs Reordered: CONSISTENT\n");
    }
    
    if (consistent) {
        printf("✓ All implementations produce consistent results\n");
    } else {
        printf("✗ Implementations produce different results\n");
    }
    printf("\n");
}

// Performance comparison for small matrices
void test_performance_small() {
    printf("=== Test 4: Performance Comparison (Small Matrix) ===\n");
    
    int A[SMALL_N][SMALL_N], B[SMALL_N][SMALL_N], C[SMALL_N][SMALL_N];
    
    srand(123);
    initialize_matrix_pattern(A, 3);
    initialize_matrix_pattern(B, 3);
    
    clock_t start, end;
    double baseline_time, optimized_time, reordered_time;
    
    // Measure baseline
    start = clock();
    for (int i = 0; i < 10; i++) { // Multiple runs for better measurement
        matrix_multiply_baseline(A, B, C);
    }
    end = clock();
    baseline_time = ((double)(end - start)) / CLOCKS_PER_SEC / 10;
    
    // Measure optimized
    start = clock();
    for (int i = 0; i < 10; i++) {
        matrix_multiply_optimized(A, B, C);
    }
    end = clock();
    optimized_time = ((double)(end - start)) / CLOCKS_PER_SEC / 10;
    
    // Measure reordered
    start = clock();
    for (int i = 0; i < 10; i++) {
        matrix_multiply_reordered(A, B, C);
    }
    end = clock();
    reordered_time = ((double)(end - start)) / CLOCKS_PER_SEC / 10;
    
    printf("Performance results for %dx%d matrices:\n", SMALL_N, SMALL_N);
    printf("  Baseline:  %.6f seconds\n", baseline_time);
    printf("  Optimized: %.6f seconds (%.2fx speedup)\n", optimized_time, baseline_time / optimized_time);
    printf("  Reordered: %.6f seconds (%.2fx speedup)\n", reordered_time, baseline_time / reordered_time);
    printf("\n");
}

int main() {
    printf("=========================================\n");
    printf("Small Matrix Test Suite (%dx%d)\n", SMALL_N, SMALL_N);
    printf("=========================================\n\n");
    
    test_identity();
    test_zero_matrix();
    test_implementation_consistency();
    test_performance_small();
    
    printf("=========================================\n");
    printf("All small tests completed!\n");
    printf("=========================================\n");
    
    return 0;
}
