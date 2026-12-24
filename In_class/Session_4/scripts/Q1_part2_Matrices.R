# 1c. 5x5 square matrix (column-wise, labels X1 to X5)
m3 <- matrix(1:25, nrow = 5, ncol = 5, byrow = FALSE,
             dimnames = list(paste0("X", 1:5), paste0("X", 1:5)))
print(m3)

# 1d. 3x3 matrix (random 1 to 100, row-wise, labeled)
set.seed(10)
m4 <- matrix(sample(1:100, 9), nrow = 3, ncol = 3, byrow = TRUE,
             dimnames = list(c("R1", "R2", "R3"), c("C1", "C2", "C3")))
print(m4)
