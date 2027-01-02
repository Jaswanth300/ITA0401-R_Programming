# Experiment 4: Arrays from Vectors with Dimension Names & Element Access
v1 <- c(10, 20, 30)
v2 <- c(40, 50, 60, 70, 80, 90)
arr <- array(c(v1, v2), dim = c(3, 3, 2),
             dimnames = list(c("R1", "R2", "R3"), c("C1", "C2", "C3"), c("T1", "T2")))
print(arr)
cat("Element [2, 3, 1]:", arr[2, 3, 1], "| Row 1 of T2:", arr[1, , "T2"], "\n")
