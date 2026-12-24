# TASK 3: Measurement-Safe Data Preparation Module
raw_moisture <- c(42.5, NA, 35.0, -5.0, 28.4)
crop_stage   <- factor(c("Seedling", "Vegetative", "Flowering", "Vegetative", "Harvest"))

valid_vals <- raw_moisture[!is.na(raw_moisture) & raw_moisture >= 0]
clean_moisture <- ifelse(is.na(raw_moisture) | raw_moisture < 0, median(valid_vals), raw_moisture)

prep_module <- list(
  Raw = raw_moisture, Clean = clean_moisture,
  Stage = crop_stage, Invalid_Fixed = sum(is.na(raw_moisture) | raw_moisture < 0)
)
cat("=== TASK 3: Measurement-Safe Data Preparation ===\n")
print(data.frame(Stage = prep_module$Stage, Raw = prep_module$Raw, Clean = prep_module$Clean))
cat("Invalid/NA Readings Fixed:", prep_module$Invalid_Fixed, "\n")
