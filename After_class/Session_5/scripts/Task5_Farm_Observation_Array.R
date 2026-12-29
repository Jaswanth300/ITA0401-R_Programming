# TASK 5: Multi-Dimensional Farm Observation Array Model
obs_vals <- c(42.0, 38.5, 29.0, 31.2, 6.5, 6.8,
              44.0, 36.0, 28.5, 30.8, 6.6, 6.9)
obs_array <- array(
  obs_vals, dim = c(2, 3, 2),
  dimnames = list(c("F101", "F102"), c("Moisture", "Temp", "pH"), c("Day1", "Day2"))
)
cat("=== TASK 5: Multi-Dimensional Farm Observation Array ===\n")
print(obs_array)
cat("2-Day Mean per Farm & Metric:\n")
print(apply(obs_array, c(1, 2), mean))
