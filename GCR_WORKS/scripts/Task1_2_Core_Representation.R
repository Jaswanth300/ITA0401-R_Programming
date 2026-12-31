# TASK 1 & 2: Blueprint & Farm/Field Core Representation
farm_id <- c("F001", "F002", "F003", "F004")
field_id <- c("FL01", "FL02", "FL03", "FL04")
region <- factor(c("North", "South", "East", "North"))
crop_char <- c("Rice", "Wheat", "Maize", "Rice")
crop_fac <- factor(crop_char, levels = c("Rice", "Wheat", "Maize", "Cotton"))
area_ha <- c(12.5, 18.0, -3.0, 15.0)
irrigated <- c(TRUE, FALSE, TRUE, FALSE)

# Validation checks
dup_ids <- any(duplicated(farm_id))
bad_area <- which(is.na(area_ha) | area_ha <= 0)
cat("Duplicate IDs:", dup_ids, "| Invalid Area Index:", bad_area, "\n")

# Fix invalid area & store in data frame
area_ha[bad_area] <- median(area_ha[area_ha > 0])
farm_df <- data.frame(farm_id, field_id, region, crop = crop_fac, area_ha, irrigated)
print(farm_df)
