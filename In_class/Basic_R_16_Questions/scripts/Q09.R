# Q9. Using apply do median of 3rd row in a 5 X 5 matrix
m <- matrix(1:25, nrow = 5, ncol = 5)
print(apply(m, 1, median)[3])
