# 1a. 3x5 matrix (1 to 15, column-wise, rows A, B, C)
m1 <- matrix(1:15, nrow = 3, ncol = 5, byrow = FALSE,
             dimnames = list(c("A", "B", "C"), paste0("C", 1:5)))
print(m1)

# 1b. 2x4 matrix (even numbers, row-wise, row & col names)
m2 <- matrix(seq(2, 16, by = 2), nrow = 2, ncol = 4, byrow = TRUE,
             dimnames = list(c("R1", "R2"), c("C1", "C2", "C3", "C4")))
print(m2)
