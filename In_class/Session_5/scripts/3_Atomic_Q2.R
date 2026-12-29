a <- c(5L, 10L, NA, 20L)
b <- a > 8L
c_sum <- sum(b, na.rm = TRUE)
d_type <- typeof(a[1:2])
e_val <- sum(a, na.rm = TRUE) / c_sum
res <- paste0(d_type, ":", e_val)
print(res)
