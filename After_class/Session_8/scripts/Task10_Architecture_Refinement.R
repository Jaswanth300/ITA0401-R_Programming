# TASK 10 Refinement: Vectorized Long Data Frame vs Dense 3D Array (Memory Check)
n_farms <- 100000; n_crops <- 4; n_days <- 7
# Long format stores only active observations per farm
long_df <- data.frame(
  farm_id = paste0("F", 1:n_farms),
  crop    = factor(sample(c("Rice", "Wheat", "Maize", "Cotton"), n_farms, TRUE)),
  day     = factor(sample(paste0("Day", 1:n_days), n_farms, TRUE)),
  moist   = runif(n_farms, 15, 50)
)
est_dense_mb <- round((n_farms * n_crops * n_days * 8) / 1048576, 2)
long_mb      <- round(as.numeric(object.size(long_df)) / 1048576, 2)
cat("Dense 3D Array (100k x 4 x 7) Est. Size:", est_dense_mb, "MB\n")
cat("Refined Long Data Frame Size:", long_mb, "MB\n")
print(round(tapply(long_df$moist, long_df$crop, mean), 2))
