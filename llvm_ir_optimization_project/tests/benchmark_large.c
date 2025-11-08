#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define SIZE 200

void initialize_matrix(double matrix[SIZE][SIZE]) {
    for (int i = 0; i < SIZE; i++) {
        for (int j = 0; j < SIZE; j++) {
            matrix[i][j] = (double)rand() / RAND_MAX;
        }
    }
}

void matrix_multiply(double A[SIZE][SIZE], double B[SIZE][SIZE], double C[SIZE][SIZE]) {
    for (int i = 0; i < SIZE; i++) {
        for (int j = 0; j < SIZE; j++) {
            C[i][j] = 0;
            for (int k = 0; k < SIZE; k++) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }
}

int main() {
    // Use static to avoid stack overflow for large matrices
    static double A[SIZE][SIZE];
    static double B[SIZE][SIZE];
    static double C[SIZE][SIZE];
    
    // Initialize random seed
    srand(42);
    
    // Initialize matrices
    initialize_matrix(A);
    initialize_matrix(B);
    
    // Perform matrix multiplication (this should take measurable time)
    matrix_multiply(A, B, C);
    
    // Print a small result to prevent optimization
    printf("Matrix multiplication completed. Sample: %f\n", C[0][0]);
    
    return 0;
}
