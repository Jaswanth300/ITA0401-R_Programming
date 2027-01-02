# Session 10 In-Class: Capstone Project Title & Data Representation
capstone <- list(
  Title = "Smart Library Circulation & Risk System",
  Student = "Naga Jaswanth (192424300)",
  Books = data.frame(
    Book_ID = c("B101", "B102", "B103", "B104"),
    Category = factor(c("Data Science", "Statistics", "Programming", "Algorithms")),
    Copies = c(5L, 3L, 4L, 2L),
    Available = c(TRUE, TRUE, FALSE, TRUE)
  )
)
cat("Capstone:", capstone$Title, "| By:", capstone$Student, "\n")
print(capstone$Books)
cat("Total Copies:", sum(capstone$Books$Copies), "\n")
