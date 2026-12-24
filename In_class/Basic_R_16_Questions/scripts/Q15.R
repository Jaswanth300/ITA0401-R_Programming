# Q15. List all the Fibonacci number till 15
fib <- numeric(15)
fib[1] <- 0
fib[2] <- 1
for (i in 3:15) {
  fib[i] <- fib[i - 1] + fib[i - 2]
}
print(fib)
