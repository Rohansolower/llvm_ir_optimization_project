#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define N 512
#define BLOCK_SIZE 32  // Optimal for most cache sizes

// Optimized version with loop tiling and cache blocking
void matrix_multiply_optimized(int A[N][N], int B[N][N], int C[N][N]) {
    // Initialize output matrix to zero
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            C[i][j] = 0;
        }
    }
    
    // Blocked matrix multiplication for better cache utilization
    for (int ii = 0; ii < N; ii += BLOCK_SIZE) {
        for (int jj = 0; jj < N; jj += BLOCK_SIZE) {
            for (int kk = 0; kk < N; kk += BLOCK_SIZE) {
                // Process block
                for (int i = ii; i < ii + BLOCK_SIZE && i < N; i++) {
                    for (int k = kk; k < kk + BLOCK_SIZE && k < N; k++) {
                        // Use register variable for frequent access
                        register int temp = A[i][k];
                        for (int j = jj; j < jj + BLOCK_SIZE && j < N; j++) {
                            C[i][j] += temp * B[k][j];
                        }
                    }
                }
            }
        }
    }
}

// Alternative optimization: Loop reordering for better cache performance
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
            register int temp = A[i][k];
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

// Print a small portion of matrix for verification
void print_matrix_subset(int matrix[N][N], int size) {
    for (int i = 0; i < size; i++) {
        for (int j = 0; j < size; j++) {
            printf("%6d ", matrix[i][j]);
        }
        printf("\n");
    }
}

int main() {
    int A[N][N], B[N][N], C[N][N];
    
    // Initialize random seed
    srand(time(NULL));
    
    printf("Initializing matrices...\n");
    initialize_matrix(A);
    initialize_matrix(B);
    
    printf("Performing optimized matrix multiplication (blocked)...\n");
    clock_t start = clock();
    matrix_multiply_optimized(A, B, C);
    clock_t end = clock();
    
    double time_taken = ((double)(end - start)) / CLOCKS_PER_SEC;
    
    printf("Optimized matrix multiplication completed!\n");
    printf("Time taken: %.3f seconds\n", time_taken);
    printf("Block size: %dx%d\n", BLOCK_SIZE, BLOCK_SIZE);
    
    // Print small subset for verification
    printf("\nFirst 5x5 elements of result matrix C:\n");
    print_matrix_subset(C, 5);
    
    return 0;
}
