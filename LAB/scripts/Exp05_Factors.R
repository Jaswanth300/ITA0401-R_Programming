# Experiment 5: Creating and Manipulating Factor Variables
data(women)
height_fac <- cut(women$height, breaks = 3, labels = c("Short", "Medium", "Tall"))
print(table(height_fac))

set.seed(10)
let_fac <- factor(sample(LETTERS[1:5], 12, replace = TRUE))
print(let_fac)
print(table(let_fac))
