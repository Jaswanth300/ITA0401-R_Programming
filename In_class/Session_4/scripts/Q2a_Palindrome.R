# 2a. Reverse a number and check palindrome
num <- 12321
temp <- num
rev_num <- 0
while (temp > 0) {
  rev_num <- rev_num * 10 + (temp %% 10)
  temp <- temp %/% 10
}
cat("Original:", num, "| Reversed:", rev_num, "\n")
if (num == rev_num) cat(num, "is a Palindrome\n") else cat(num, "is Not a Palindrome\n")
