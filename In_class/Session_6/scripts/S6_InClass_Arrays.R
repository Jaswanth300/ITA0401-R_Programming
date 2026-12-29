# Session 6 In-Class Part 1: Creating and Manipulating Arrays
arr <- array(1:12, dim = c(2, 3, 2),
             dimnames = list(c("R1", "R2"), c("C1", "C2", "C3"), c("Layer1", "Layer2")))
cat("Original 3D Array:\n")
print(arr)
cat("Element [2, 3, 1]:", arr[2, 3, 1], "| Layer2 ColMeans:", colMeans(arr[, , 2]), "\n")
