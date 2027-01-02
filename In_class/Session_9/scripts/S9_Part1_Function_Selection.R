# Session 9 In-Class Part 1: Function Selection & Result Interpretation
calc_bill <- function(units) {
  if (units <= 100) return(0)
  if (units <= 250) return((units - 100) * 3.0)
  return(450 + (units - 250) * 5.5)
}
houses <- c(H1 = 85, H2 = 210, H3 = 420)
bills  <- sapply(houses, calc_bill)
res <- data.frame(Units = houses, Bill_Rs = bills, Per_Unit = round(bills / houses, 2))
cat("=== Function Selection: Slab Bill Summary ===\n")
print(res)
