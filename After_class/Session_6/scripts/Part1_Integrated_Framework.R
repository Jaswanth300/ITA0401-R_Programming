# Session 6 Part 1: Integrated Smart Agriculture Pipeline
farm_id   <- c("F101", "F102", "F103", "F104")
crop      <- factor(c("Rice", "Wheat", "Maize", "Cotton"))
raw_moist <- c(42.5, NA, 26.0, -4.0)
irrigated <- c(TRUE, FALSE, FALSE, FALSE)

valid_m     <- raw_moist[!is.na(raw_moist) & raw_moist >= 0]
clean_moist <- ifelse(is.na(raw_moist) | raw_moist < 0, median(valid_m), raw_moist)
needs_water <- (clean_moist < 30) & (!irrigated)

agri_df <- data.frame(Farm = farm_id, Crop = crop, Moisture = clean_moist,
                      Irrigated = irrigated, Needs_Water = needs_water)
cat("=== Integrated Smart Agriculture Data Frame ===\n")
print(agri_df)
cat("Farms Needing Water:", paste(agri_df$Farm[needs_water], collapse = ", "), "\n")
