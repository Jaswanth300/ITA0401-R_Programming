# TASK 4: Farm-by-Crop Matrix Processing Engine
yield_data <- c(4.2, 3.8, 5.1, 3.5, 4.0, 4.6, 5.0, 3.9, 4.8, 4.1, 3.7, 5.3)
farm_crop_mat <- matrix(
  yield_data, nrow = 4, ncol = 3, byrow = TRUE,
  dimnames = list(c("F101", "F102", "F103", "F104"), c("Rice", "Wheat", "Maize"))
)
cat("=== TASK 4: Farm-by-Crop Matrix Processing Engine ===\n")
print(farm_crop_mat)
cat("Farm Totals (tons):", rowSums(farm_crop_mat), "\n")
cat("Crop Averages (tons):", round(colMeans(farm_crop_mat), 2), "\n")
