# Session 5 In-Class: Matrix Algebra (Add, Multiply, Transpose, Det, Inverse)
A <- matrix(c(2, 1, 1, 3), nrow = 2, ncol = 2, byrow = TRUE)
B <- matrix(c(1, 4, 2, 2), nrow = 2, ncol = 2, byrow = TRUE)

cat("A + B:\n"); print(A + B)
cat("A %*% B:\n"); print(A %*% B)
cat("Transpose of A:\n"); print(t(A))
cat("Determinant of A:", det(A), "\n")
cat("Inverse of A:\n"); print(solve(A))
