v1 <- c(10, 20, 30, 40, 50, 60)
v2 <- c(1, 2, 3)
res <- v1 + v2
idx <- res %% 3 == 0
filtered <- res[idx]
out <- sum(filtered)
print(out)
