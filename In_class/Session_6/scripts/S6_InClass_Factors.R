# Session 6 In-Class Part 2: Factors for Categorical Data
grades <- factor(c("A", "S", "B", "A", "S", "C"),
                 levels = c("C", "B", "A", "S"), ordered = TRUE)
cat("Ordered Factor:\n")
print(grades)
cat("Frequency Table:\n")
print(table(grades))
cat("Students with Grade >= A:", sum(grades >= "A"), "\n")
