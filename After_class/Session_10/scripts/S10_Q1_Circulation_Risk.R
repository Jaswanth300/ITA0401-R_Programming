# Q1: Adaptive Book Circulation Risk & Suspension System
calc_risk <- function(late_days, lost_books) {
  risk <- numeric(length(late_days))
  status <- character(length(late_days))
  for (i in seq_along(late_days)) {
    risk[i] <- late_days[i] * 2 + lost_books[i] * 25
    if (risk[i] >= 50) status[i] <- "Suspended"
    else if (risk[i] >= 20) status[i] <- "Warning"
    else status[i] <- "Active"
  }
  data.frame(Member = paste0("M", seq_along(late_days)),
             Late_Days = late_days, Lost = lost_books, Risk = risk, Status = status)
}
res <- calc_risk(c(2, 12, 5, 28), c(0, 0, 1, 1))
cat("=== Q1: Book Circulation Risk & Suspension ===\n")
print(res)
