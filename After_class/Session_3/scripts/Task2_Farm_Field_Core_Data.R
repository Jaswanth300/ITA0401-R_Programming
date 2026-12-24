# TASK 2: Farm and Field Core-Data Representation
farm_id   <- c("F101", "F102", "F103", "F104")
crop      <- c("Rice", "Wheat", "Maize", "Cotton")
area_ha   <- c(12.5, 18.0, 10.5, 15.0)
moisture  <- c(42.3, 28.5, 35.0, 24.8)
soil_ph   <- c(6.4, 7.1, 6.8, 7.5)
irrigated <- c(TRUE, FALSE, TRUE, FALSE)

farm_data <- data.frame(farm_id, crop, area_ha, moisture, soil_ph, irrigated)
cat("=== TASK 2: Farm & Field Core-Data Representation ===\n")
print(farm_data)
cat("Total Area (ha):", sum(area_ha), "| Avg Moisture (%):", mean(moisture), "\n")
