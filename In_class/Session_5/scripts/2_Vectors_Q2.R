scores <- c(a = 15, b = 25, c = 35, d = 45)
sub <- scores[-c(2, 4)]
sub["c"] <- sub["c"] + 5
val1 <- sub[2]
val2 <- sub[3]
ans <- unname(val1) + ifelse(is.na(val2), 10, val2)
print(ans)
