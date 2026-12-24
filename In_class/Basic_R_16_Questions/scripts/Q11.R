# Q11. Using apply do standard deviation of 2nd row in a 5 X 5 matrix
m <- matrix(1:25, nrow = 5, ncol = 5)
print(apply(m, 1, sd)[2])
