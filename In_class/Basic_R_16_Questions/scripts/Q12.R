# Q12. Using lapply do find the square root of each element of 5 X 5 matrix
m <- matrix(1:25, nrow = 5, ncol = 5)
res <- matrix(unlist(lapply(m, sqrt)), nrow = 5, ncol = 5)
print(round(res, 2))
