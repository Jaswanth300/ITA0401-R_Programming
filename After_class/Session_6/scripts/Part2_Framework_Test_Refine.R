# Session 6 Part 2: Framework Testing & Refinement
yield_mat <- matrix(c(4.2, 3.8, 5.1, 3.5, 4.0, 4.6, 5.0, 3.9, 4.8, 4.1, 3.7, 5.3),
                    nrow = 4, ncol = 3, byrow = TRUE,
                    dimnames = list(c("F101", "F102", "F103", "F104"), c("Rice", "Wheat", "Maize")))
clean_moist <- c(42.5, 34.25, 26.0, 34.25)

tests <- c(
  No_NA = all(!is.na(clean_moist)),
  Valid_Range = all(clean_moist >= 0 & clean_moist <= 100),
  Matrix_Shape = all(dim(yield_mat) == c(4, 3)),
  Positive_Yield = all(yield_mat > 0)
)
cat("=== Framework Automated Validation Tests ===\n")
print(tests)
cat("All Tests Passed:", all(tests), "| Total Yield (tons):", sum(yield_mat), "\n")
