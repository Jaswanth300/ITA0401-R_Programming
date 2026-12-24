# 2b. Check whether a given year is a leap year
year <- 2024
if ((year %% 4 == 0 && year %% 100 != 0) || (year %% 400 == 0)) {
  cat(year, "is a Leap Year\n")
} else {
  cat(year, "is Not a Leap Year\n")
}
