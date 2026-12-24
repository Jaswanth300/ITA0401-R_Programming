# Q5. Skip 4th element and multiply the rest of the elements from 11 to 20
v <- 11:20
prod_val <- 1
for (i in 1:length(v)) {
  if (i == 4) next
  prod_val <- prod_val * v[i]
}
print(prod_val)
