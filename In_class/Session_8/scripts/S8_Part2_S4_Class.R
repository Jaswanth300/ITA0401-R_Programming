# Session 8 In-Class Part 2: Designing a Simple S4 Class
setClass("Student", slots = c(id = "character", name = "character", marks = "numeric"))
setMethod("show", "Student", function(object) {
  cat(sprintf("ID: %s | Name: %s | Marks: %.1f\n", object@id, object@name, object@marks))
})
s1 <- new("Student", id = "192424300", name = "Naga Jaswanth", marks = 92)
show(s1)
cat("Is S4:", isS4(s1), "\n")
