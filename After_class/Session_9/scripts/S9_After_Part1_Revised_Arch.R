# Session 9 After-Class Part 1: Revised Architecture (100k Farms, 40 Crops)
set.seed(99)
n_farms <- 100000
crops_40 <- paste0("Crop_", sprintf("%02d", 1:40))

t0 <- proc.time()[3]
farm_core <- data.frame(
  farm_id = paste0("F", 1:n_farms),
  crop    = factor(sample(crops_40, n_farms, replace = TRUE), levels = crops_40),
  moist   = runif(n_farms, 15, 50),
  soil_ph = runif(n_farms, 5.5, 8.0)
)
t1 <- proc.time()[3]

# Frequent single-field update helper
update_field <- function(df, id, new_moist) {
  idx <- match(id, df$farm_id)
  if (!is.na(idx) && new_moist >= 0 && new_moist <= 100) df$moist[idx] <- new_moist
  df
}
farm_core <- update_field(farm_core, "F500", 38.4)
cat("100k Farms (40 Crops) Build Time:", round(t1 - t0, 4), "s | Size:",
    round(as.numeric(object.size(farm_core)) / 1048576, 2), "MB\n")
cat("Updated F500 Moisture:", farm_core$moist[500], "\n")
