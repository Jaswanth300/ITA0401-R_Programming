# Q8. Using apply do mean of 3rd column in a 5 X 5 matrix
m <- matrix(1:25, nrow = 5, ncol = 5)
print(apply(m, 2, mean)[3])
