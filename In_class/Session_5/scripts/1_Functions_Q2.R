adder <- function(n) {
  function(x) { n <<- n + x; n }
}
f <- adder(10)
v1 <- f(4)
v2 <- f(6)
print(c(v1, v2))
