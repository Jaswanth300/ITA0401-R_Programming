# Q2: Fault-Tolerant Academic Access & Borrowing Eligibility Engine
check_eligibility <- function(role, overdue, dues) {
  if (is.na(overdue) || is.na(dues) || overdue < 0 || dues < 0)
    return(list(Eligible = FALSE, Limit = 0L, Reason = "Invalid/NA input"))
  limit <- switch(as.character(role), Faculty = 10L, PG = 6L, UG = 4L, 0L)
  if (limit == 0L) return(list(Eligible = FALSE, Limit = 0L, Reason = "Unknown role"))
  if (overdue > 3 || dues > 500) return(list(Eligible = FALSE, Limit = 0L, Reason = "Overdue/Dues"))
  list(Eligible = TRUE, Limit = limit, Reason = "Approved")
}
t0 <- proc.time()[3]
cases <- list(c("UG", 1, 100), c("Faculty", 0, 0), c("PG", 5, 200), c("UG", NA, 50))
out <- do.call(rbind, lapply(cases, function(x) {
  r <- check_eligibility(x[1], as.numeric(x[2]), as.numeric(x[3]))
  data.frame(Role = x[1], Eligible = r$Eligible, Limit = r$Limit, Reason = r$Reason)
}))
cat("=== Q2: Fault-Tolerant Eligibility Engine ===\n")
print(out)
cat("Elapsed (s):", round(proc.time()[3] - t0, 4), "\n")
