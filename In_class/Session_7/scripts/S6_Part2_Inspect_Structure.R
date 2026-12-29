# Session 6 In-Class: Inspecting Data Frame Structure
df <- data.frame(
  ID = 1:4,
  Name = c("Arun", "Priya", "Kiran", "Divya"),
  Score = c(85, 92, 78, 88),
  Pass = c(TRUE, TRUE, TRUE, TRUE)
)
cat("Dimensions:", dim(df), "| Names:", names(df), "\n")
str(df)
print(summary(df))
