# TASK 9, 10, 11: Integrated Test, 5k vs 100k Scalability & Revised Architecture
set.seed(123)
bench <- function(n_farms) {
  t0 <- proc.time()[3]
  df <- data.frame(id = paste0("F", 1:n_farms), crop = factor(sample(c("Rice", "Wheat", "Maize", "Cotton"), n_farms, TRUE)),
                   area = runif(n_farms, 1, 20), moist = runif(n_farms, 15, 50))
  t1 <- proc.time()[3]
  alert <- df$moist < 30
  agg <- tapply(df$area, df$crop, sum)
  t2 <- proc.time()[3]
  c(Build_s = round(t1 - t0, 4), Process_s = round(t2 - t1, 4), Size_MB = round(as.numeric(object.size(df)) / 1048576, 2))
}
res_5k <- bench(5000); res_100k <- bench(100000)
comp <- rbind(`5,000 Farms` = res_5k, `100,000 Farms` = res_100k)
print(comp)

png("/home/jaswanth/JASWANTH/COLLEGE/R-Programming/GCR_WORKS/screenshots/Task10_Scalability_Plot.png", width = 750, height = 420)
barplot(t(comp[, 1:2]), beside = TRUE, col = c("#2b6cb0", "#ed8936"),
        main = "Execution Time: 5,000 vs 100,000 Farms", ylab = "Time (seconds)", legend.text = c("Build DF", "Filter + Aggregate"))
dev.off()
