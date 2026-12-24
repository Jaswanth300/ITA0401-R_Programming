# Q6. Using repeat add the first 10 odd numbers
i <- 1
sum_odd <- 0
repeat {
  sum_odd <- sum_odd + (2 * i - 1)
  i <- i + 1
  if (i > 10) break
}
print(sum_odd)
