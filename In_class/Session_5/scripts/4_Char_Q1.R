codes <- c("r_101_a", "r_202_b", "r_303_a")
upper_c <- toupper(codes)
clean_c <- gsub("_", "-", upper_c)
suffix <- substr(clean_c, 7, 7)
matched <- clean_c[suffix == "A"]
final_str <- paste(matched, collapse = " & ")
print(final_str)
