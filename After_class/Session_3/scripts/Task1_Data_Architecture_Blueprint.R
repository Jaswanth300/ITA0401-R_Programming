# TASK 1: Platform Enquiry & Data Architecture Blueprint
platform <- "AgroSense Smart Monitoring"
total_sensors <- 5L * 4L
blueprint <- data.frame(
  Field = c("Farm_ID", "Crop", "Moisture", "Temp", "Irrigated"),
  Type  = c("character", "character", "numeric", "numeric", "logical"),
  Unit  = c("Code", "Name", "%", "degC", "Bool")
)
cat("=== TASK 1: Platform Enquiry & Data Architecture Blueprint ===\n")
cat("Platform:", platform, "| Total Sensors:", total_sensors, "\n")
print(blueprint)
