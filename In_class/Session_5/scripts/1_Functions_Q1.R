x <- 10
calc <- function(a, b = x * 2) {
  x <- 5
  res <- a + b
  return(res)
}
print(calc(3))
