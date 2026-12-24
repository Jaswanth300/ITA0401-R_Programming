# Q10. Using apply do sum of 5th column in a 5 X 5 matrix
m <- matrix(1:25, nrow = 5, ncol = 5)
print(apply(m, 2, sum)[5])
