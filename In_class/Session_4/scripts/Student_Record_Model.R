# Session 4 In-Class: Hands-on Modelling a Student Record
student_id   <- "192424300"
student_name <- "Naga Jaswanth"
subjects     <- c("R Programming", "MPMC", "Java", "Applied Maths")
marks        <- c(92, 88, 90, 85)
grade        <- factor(c("S", "A", "S", "A"))

student_record <- list(
  ID = student_id, Name = student_name,
  Marks = data.frame(Subject = subjects, Marks = marks, Grade = grade),
  Average = mean(marks)
)
cat("=== Session 4 In-Class: Student Record Model ===\n")
print(student_record$Marks)
cat("Student:", student_record$Name, "| Avg Marks:", student_record$Average, "\n")
