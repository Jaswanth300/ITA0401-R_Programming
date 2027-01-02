# Experiment 3: 3D Array with Specified Rows, Columns, and Tables
arr_3d <- array(1:18, dim = c(3, 3, 2),
                dimnames = list(paste0("R", 1:3), paste0("C", 1:3), c("Table1", "Table2")))
print(arr_3d)
