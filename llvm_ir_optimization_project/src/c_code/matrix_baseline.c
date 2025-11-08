#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define N 512  // Matrix size

// Baseline naive matrix multiplication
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
    
    printf("Performing baseline matrix multiplication...\n");
    clock_t start = clock();
    matrix_multiply_baseline(A, B, C);
    clock_t end = clock();
    
    double time_taken = ((double)(end - start)) / CLOCKS_PER_SEC;
    
    printf("Baseline matrix multiplication completed!\n");
    printf("Time taken: %.3f seconds\n", time_taken);
    
    // Print small subset for verification
    printf("\nFirst 5x5 elements of result matrix C:\n");
    print_matrix_subset(C, 5);
    
    return 0;
}
