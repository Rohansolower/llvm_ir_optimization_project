#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define SIZE 500  // Much larger size

// Matrix multiplication with large matrices
void matrix_multiply_large(double **A, double **B, double **C, int size) {
    for (int i = 0; i < size; i++) {
        for (int j = 0; j < size; j++) {
            C[i][j] = 0.0;
            for (int k = 0; k < size; k++) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }
}

// Initialize large matrix
void initialize_large_matrix(double **matrix, int size) {
    for (int i = 0; i < size; i++) {
        for (int j = 0; j < size; j++) {
            matrix[i][j] = (double)rand() / RAND_MAX * 10.0;
        }
    }
}

// Allocate large 2D array
double** allocate_large_matrix(int size) {
    double **matrix = (double**)malloc(size * sizeof(double*));
    if (!matrix) return NULL;
    
    for (int i = 0; i < size; i++) {
        matrix[i] = (double*)malloc(size * sizeof(double));
        if (!matrix[i]) {
            // Clean up on failure
            for (int j = 0; j < i; j++) {
                free(matrix[j]);
            }
            free(matrix);
            return NULL;
        }
    }
    return matrix;
}

// Free large matrix
void free_large_matrix(double **matrix, int size) {
    if (!matrix) return;
    
    for (int i = 0; i < size; i++) {
        free(matrix[i]);
    }
    free(matrix);
}

int main() {
    const int size = SIZE;
    int iterations = 3;  // Multiple iterations
    double total_result = 0.0;
    
    printf("Starting large matrix benchmark (%dx%d, %d iterations)...\n", size, size, iterations);
    
    // Allocate matrices
    double **A = allocate_large_matrix(size);
    double **B = allocate_large_matrix(size);
    double **C = allocate_large_matrix(size);
    
    if (!A || !B || !C) {
        fprintf(stderr, "Memory allocation failed!\n");
        return 1;
    }
    
    // Initialize with fixed seed for consistency
    srand(42);
    initialize_large_matrix(A, size);
    initialize_large_matrix(B, size);
    
    // Perform benchmark iterations
    for (int iter = 0; iter < iterations; iter++) {
        matrix_multiply_large(A, B, C, size);
        
        // Use results to prevent optimization
        total_result += C[0][0] + C[size-1][size-1];
        
        // Re-initialize for next iteration
        if (iter < iterations - 1) {
            initialize_large_matrix(A, size);
            initialize_large_matrix(B, size);
        }
    }
    
    printf("Benchmark completed. Total result: %f\n", total_result);
    
    // Clean up
    free_large_matrix(A, size);
    free_large_matrix(B, size);
    free_large_matrix(C, size);
    
    return 0;
}
