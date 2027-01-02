# Experiment 2: Labeled Matrices (5x4, 3x3, 2x2)
m_5x4 <- matrix(1:20, nrow = 5, ncol = 4, byrow = TRUE,
                dimnames = list(paste0("R", 1:5), paste0("C", 1:4)))
m_3x3 <- matrix(1:9, nrow = 3, ncol = 3, byrow = FALSE,
                dimnames = list(c("A", "B", "C"), c("X", "Y", "Z")))
m_2x2 <- matrix(c(10, 20, 30, 40), nrow = 2, ncol = 2, byrow = TRUE,
                dimnames = list(c("Row1", "Row2"), c("Col1", "Col2")))
print(m_5x4); print(m_3x3); print(m_2x2)
