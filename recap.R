prices <- c(12, 45, 8, 30, 19)
quantities <- c(3, 1, 10, 2, 5)

totals <- prices*quantities
totals

totals > 50

totals[c(2, 4)]
totals[totals > 50]


# NEW: Use the round() function to round these numbers to 2 decimal places

numbers <- c(54.32098423342, 92.68123849732, 37.1238723487)

help(round)