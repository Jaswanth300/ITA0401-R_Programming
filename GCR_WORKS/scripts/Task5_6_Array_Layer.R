# TASK 5: 3D Farm Observation Array
obs_arr <- array(c(42, 38, 29, 31, 6.5, 6.8, 44, 36, 28, 30, 6.6, 6.9),
                 dim = c(2, 3, 2),
                 dimnames = list(c("F001", "F002"), c("Moisture", "Temp", "pH"), c("Day1", "Day2")))
cat("2-Day Mean Matrix:\n")
print(apply(obs_arr, c(1, 2), mean))

# TASK 6: Integrated List + Factor + Data Frame Layer
soil_type <- factor(c("Loam", "Clay", "Sandy", "Loam"))
farm_layer <- list(
  Meta = list(Project = "SmartAgri", Farms = 4L),
  Records = data.frame(Farm = c("F001", "F002", "F003", "F004"), Soil = soil_type, Yield = c(4.5, 3.2, 4.8, 3.6)),
  ObsArray = obs_arr
)
print(farm_layer$Records)
