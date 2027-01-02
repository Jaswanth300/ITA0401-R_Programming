# Session 9 After-Class Part 2: Validation & Crop Summary (40 Varieties)
set.seed(99)
crops_40 <- paste0("Crop_", sprintf("%02d", 1:40))
farm_core <- data.frame(
  farm_id = paste0("F", 1:100000),
  crop    = factor(sample(crops_40, 100000, replace = TRUE), levels = crops_40),
  moist   = runif(100000, 15, 50),
  soil_ph = runif(100000, 5.5, 8.0)
)
checks <- c(
  No_NA_Moist = all(!is.na(farm_core$moist)),
  Valid_pH    = all(farm_core$soil_ph >= 0 & farm_core$soil_ph <= 14),
  Crop_Levels = nlevels(farm_core$crop) == 40L
)
print(checks)
cat("Top 5 Crop Mean Moisture:\n")
print(round(head(tapply(farm_core$moist, farm_core$crop, mean), 5), 2))
