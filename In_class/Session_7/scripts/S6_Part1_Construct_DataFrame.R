# Session 6 In-Class: Constructing Data Frames from Vectors & Matrix
mat <- matrix(c(101, 85, 102, 90, 103, 78), nrow = 3, byrow = TRUE,
              dimnames = list(NULL, c("RollNo", "Marks")))
df_from_mat <- as.data.frame(mat)
df_from_mat$Name  <- c("Arun", "Priya", "Kiran")
df_from_mat$Grade <- factor(c("A", "S", "B"))

cat("=== Constructed Data Frame ===\n")
print(df_from_mat)
