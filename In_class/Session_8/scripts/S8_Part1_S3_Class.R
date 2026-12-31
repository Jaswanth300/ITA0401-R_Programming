# Session 8 In-Class Part 1: Designing a Simple S3 Class
create_book <- function(title, author, price) {
  obj <- list(title = title, author = author, price = price)
  class(obj) <- "book"
  return(obj)
}
print.book <- function(x) {
  cat(sprintf("Book: %s | Author: %s | Price: Rs. %.2f\n", x$title, x$author, x$price))
}
b1 <- create_book("R Programming", "Ihaka", 450)
print(b1)
cat("Class:", class(b1), "\n")
