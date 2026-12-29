# Session 5 In-Class: Solving Linear System Ax = b & Correlation Matrix
A <- matrix(c(3, 1, 1, 2), nrow = 2, ncol = 2, byrow = TRUE)
b <- c(9, 8)
x <- solve(A, b)
cat("Solution (Ax = b):", x, "\n")

X <- matrix(c(10, 20, 30, 12, 25, 28, 15, 30, 35, 18, 32, 40), nrow = 4, byrow = TRUE,
            dimnames = list(NULL, c("V1", "V2", "V3")))
cat("Correlation Matrix:\n"); print(round(cor(X), 2))
