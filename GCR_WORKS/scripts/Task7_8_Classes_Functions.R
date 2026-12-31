# TASK 7: S3 vs S4 Class Prototype
farm_s3 <- function(id, crop, area, moist) {
  structure(list(id = id, crop = crop, area = area, moist = moist), class = "farm_s3")
}
print.farm_s3 <- function(x) cat(sprintf("[S3] %s (%s): %.1f ha, %.1f%%\n", x$id, x$crop, x$area, x$moist))
setClass("FarmS4", slots = c(id = "character", crop = "character", area = "numeric", moist = "numeric"))
f_s3 <- farm_s3("F001", "Rice", 12.5, 42.0)
f_s4 <- new("FarmS4", id = "F002", crop = "Wheat", area = 18.0, moist = 27.5)
print(f_s3)
cat("[S4] Slot id:", f_s4@id, "| Crop:", f_s4@crop, "\n")

# TASK 8: Reusable Function Library
clean_moist <- function(x) { v <- x[!is.na(x) & x >= 0 & x <= 100]; ifelse(is.na(x) | x < 0 | x > 100, median(v), x) }
need_water <- function(m, thresh = 30) m < thresh
est_yield <- function(area, rate = 3.5) area * rate
farm_summary <- function(id, area, moist) {
  cm <- clean_moist(moist)
  data.frame(Farm = id, CleanMoist = cm, Irrigate = need_water(cm), EstYield = est_yield(area))
}
print(farm_summary(c("F001", "F002", "F003"), c(12.5, 18.0, 10.5), c(42.0, NA, 25.0)))
