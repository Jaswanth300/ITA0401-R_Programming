# TASK 8: Reusable R Function Library for Agriculture Framework
clean_moisture <- function(x) {
  valid <- x[!is.na(x) & x >= 0]
  ifelse(is.na(x) | x < 0, median(valid), x)
}
irrigation_status <- function(moist, threshold = 30) {
  ifelse(moist < threshold, "Needs_Water", "Optimal")
}
calc_yield <- function(area_ha, rate_per_ha = 3.5) area_ha * rate_per_ha

raw_m <- c(42.0, NA, 25.5, -3.0)
clean_m <- clean_moisture(raw_m)
res_df <- data.frame(Raw = raw_m, Clean = clean_m,
                     Status = irrigation_status(clean_m),
                     Est_Yield = calc_yield(c(12, 15, 10, 14)))
cat("=== TASK 8: Reusable Function Library Output ===\n")
print(res_df)
