# TASK 6: Integrated Farm Record, Factor and Data-Frame Layer
farm_id <- c("F101", "F102", "F103", "F104")
crop    <- factor(c("Rice", "Wheat", "Maize", "Rice"))
status  <- factor(c("Optimal", "Dry", "Optimal", "Dry"), levels = c("Dry", "Optimal"))
yield_t <- c(4.5, 3.2, 4.8, 3.6)

field_df <- data.frame(Farm = farm_id, Crop = crop, Status = status, Yield = yield_t)
farm_layer <- list(System = "AgroSense", Records = field_df, Status_Count = table(status))

cat("=== TASK 6: Integrated Farm Record, Factor & Data-Frame Layer ===\n")
print(farm_layer$Records)
print(farm_layer$Status_Count)
