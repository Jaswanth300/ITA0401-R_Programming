# 2c. 100 random numbers (uniform 1 to 50) & count in intervals of 10
set.seed(42)
vals <- runif(100, min = 1, max = 50)
counts <- table(cut(vals, breaks = seq(0, 50, by = 10)))
print(counts)
