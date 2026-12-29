# TASK 7: Object-Oriented Farm/Crop Model Using S3 Class
create_farm <- function(id, crop, area_ha, moisture) {
  obj <- list(id = id, crop = crop, area_ha = area_ha, moisture = moisture)
  class(obj) <- "farm_crop"
  return(obj)
}
print.farm_crop <- function(x) {
  cat(sprintf("Farm %s | Crop: %s | Area: %.1f ha | Moisture: %.1f%%\n",
              x$id, x$crop, x$area_ha, x$moisture))
}
f1 <- create_farm("F101", "Rice", 12.5, 42.3)
f2 <- create_farm("F102", "Wheat", 18.0, 28.5)
cat("=== TASK 7: S3 Farm/Crop Class Objects ===\n")
print(f1); print(f2)
cat("Class of f1:", class(f1), "\n")
