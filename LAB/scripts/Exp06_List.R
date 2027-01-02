# Experiment 6: List with vectors, matrices, and functions
vec <- c(10, 20, 30)
mat <- matrix(1:4, nrow = 2, ncol = 2)
add_num <- function(a, b) {
  return(a + b)
}

my_list <- list(Vector = vec, Matrix = mat, Function = add_num)
print(my_list)
cat("Function call result:", my_list$Function(5, 10), "\n")
