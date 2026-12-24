# 3b. Transpose and determinant of a matrix
M <- matrix(c(2, 1, 3, 0, 4, 1, 5, 2, 2), nrow = 3, ncol = 3, byrow = TRUE)
cat("Transpose:\n")
print(t(M))
cat("Determinant:", det(M), "\n")
