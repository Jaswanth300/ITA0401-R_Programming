# Q14. Find the 15 fibonacci number
fib <- numeric(15)
fib[1] <- 0
fib[2] <- 1
for (i in 3:15) {
  fib[i] <- fib[i - 1] + fib[i - 2]
}
print(fib[15])
