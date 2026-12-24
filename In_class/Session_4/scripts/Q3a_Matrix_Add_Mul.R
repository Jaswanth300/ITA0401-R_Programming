# 3a. Two 3x3 matrices: addition and multiplication
A <- matrix(1:9, nrow = 3, ncol = 3)
B <- matrix(9:1, nrow = 3, ncol = 3)
cat("Addition (A + B):\n")
print(A + B)
cat("Matrix Multiplication (A %*% B):\n")
print(A %*% B)
