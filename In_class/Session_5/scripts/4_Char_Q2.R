raw <- "Data,Science,R"
parts <- unlist(strsplit(raw, ","))
chars <- nchar(parts)
len <- length(parts)
tagged <- paste0(parts, "(", chars, ")")
res <- paste(tagged[chars >= len], collapse = ", ")
print(res)
