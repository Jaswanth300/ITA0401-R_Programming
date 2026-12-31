# TASK 10: Scalability & Maintainability Evaluation (5,000 vs 100,000 Farms)
set.seed(123)
run_bench <- function(n_farms) {
  t0 <- proc.time()[3]
  df <- data.frame(
    farm_id = paste0("F", 1:n_farms),
    crop    = factor(sample(c("Rice", "Wheat", "Maize", "Cotton"), n_farms, TRUE)),
    area_ha = runif(n_farms, 1, 20),
    moist   = runif(n_farms, 15, 50)
  )
  t1 <- proc.time()[3]
  dry_flag <- df$moist < 30
  t2 <- proc.time()[3]
  crop_area <- tapply(df$area_ha, df$crop, sum)
  t3 <- proc.time()[3]
  c(Build_s = round(t1 - t0, 4), Filter_s = round(t2 - t1, 4),
    Aggregate_s = round(t3 - t2, 4), Size_MB = round(as.numeric(object.size(df)) / 1048576, 2))
}
res_5k <- run_bench(5000); res_100k <- run_bench(100000)
comp <- rbind(`5,000 Farms` = res_5k, `100,000 Farms` = res_100k)
print(comp)

png("/home/jaswanth/JASWANTH/COLLEGE/R-Programming/After_class/Session_8/screenshots/Task10_Plot.png", width = 760, height = 420)
barplot(t(comp[, 1:3]), beside = TRUE, col = c("#2b6cb0", "#ed8936", "#38a169"),
        main = "Scalability Evaluation: 5,000 vs 100,000 Farms", ylab = "Time (seconds)",
        legend.text = c("Build DF", "Logical Filter", "Crop Aggregate"))
dev.off()
