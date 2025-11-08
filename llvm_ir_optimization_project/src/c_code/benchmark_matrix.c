#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define SIZE 300  // Larger size for measurable timing

// Matrix multiplication function that does real work
void matrix_multiply_large(double **A, double **B, double **C, int size) {
    for (int i = 0; i < size; i++) {
        for (int j = 0; j < size; j++) {
            C[i][j] = 0;
            for (int k = 0; k < size; k++) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }
}

// Initialize matrix with random values
void initialize_matrix(double **matrix, int size) {
    for (int i = 0; i < size; i++) {
        for (int j = 0; j < size; j++) {
            matrix[i][j] = (double)rand() / RAND_MAX * 100.0;
        }
    }
}

// Allocate 2D array
double** allocate_matrix(int size) {
    double **matrix = (double**)malloc(size * sizeof(double*));
    for (int i = 0; i < size; i++) {
        matrix[i] = (double*)malloc(size * sizeof(double));
    }
    return matrix;
}

// Free 2D array
void free_matrix(double **matrix, int size) {
    for (int i = 0; i < size; i++) {
        free(matrix[i]);
    }
    free(matrix);
}

int main() {
    int size = SIZE;
    
    // Allocate matrices
    double **A = allocate_matrix(size);
    double **B = allocate_matrix(size);
    double **C = allocate_matrix(size);
    
    // Initialize with deterministic random values
    srand(42);  // Fixed seed for consistent results
    
    initialize_matrix(A, size);
    initialize_matrix(B, size);
    
    // Perform multiple matrix multiplications to ensure measurable time
    int iterations = 5;
    double total = 0.0;
    
    for (int iter = 0; iter < iterations; iter++) {
        matrix_multiply_large(A, B, C, size);
        
        // Use the result to prevent optimization
        total += C[0][0] + C[size-1][size-1];
    }
    
    // Print verification result
    printf("Benchmark completed. Verification sum: %f\n", total);
    printf("Matrix size: %dx%d, Iterations: %d\n", size, size, iterations);
    
    // Free memory
    free_matrix(A, size);
    free_matrix(B, size);
    free_matrix(C, size);
    
    return 0;
}
