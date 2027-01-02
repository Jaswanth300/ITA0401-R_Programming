# Session 9 In-Class Part 2: S3, S4 and Reference Class Comparison
# S3 Class
student_s3 <- structure(list(name = "Naga Jaswanth", avg = 89.5), class = "student_rec")
print.student_rec <- function(x) cat("[S3]", x$name, "| Avg:", x$avg, "\n")

# S4 Class
setClass("AccountS4", slots = c(holder = "character", balance = "numeric"))
acc <- new("AccountS4", holder = "Naga Jaswanth", balance = 6500)

# Reference Class (Mutable)
Wallet <- setRefClass("Wallet", fields = list(cash = "numeric"),
  methods = list(spend = function(amt) cash <<- cash - amt))
w <- Wallet$new(cash = 1000); w$spend(250)

print(student_s3)
cat("[S4] Holder:", acc@holder, "| Balance:", acc@balance, "\n")
cat("[RefClass] Remaining cash:", w$cash, "\n")
