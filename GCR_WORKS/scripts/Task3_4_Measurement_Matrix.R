# TASK 3: Coercion & Measurement-Safe Check
mix_test <- c(6.5, "42.0", TRUE)
cat("Mixed vector typeof:", typeof(mix_test), "\n")
safe_num <- function(x) {
  v <- suppressWarnings(as.numeric(x))
  ifelse(is.na(v) | v < 0, NA_real_, v)
}
cat("Safe numeric test:", safe_num(c("6.5", "-2", "bad", "7.1")), "\n")

# TASK 4: Farm-by-Crop Matrix Engine
yield_mat <- matrix(c(4.2, 3.8, 5.1, 3.5, 4.0, 4.6, 5.0, 3.9, 4.8, 4.1, 3.7, 5.3),
                    nrow = 4, byrow = TRUE,
                    dimnames = list(c("F001", "F002", "F003", "F004"), c("Rice", "Wheat", "Maize")))
print(yield_mat)
cat("Farm Totals:", rowSums(yield_mat), "| Crop Means:", round(colMeans(yield_mat), 2), "\n")
