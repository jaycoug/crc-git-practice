
# 1. Install packages dplyr, ggplot2, Hmisc

install.packages("dplyr")
install.packages("ggplot2")
install.packages("Hmisc")


# 2. Load the installed packages

library(dplyr)
library(ggplot2)
library(Hmisc)


# 3. Check data structure of full data set, notice categorical variables recognized as integers. Check frequency tables for fit and insurance column variables.

crc_dat <- read.csv("data/CRC.csv")

str(crc_dat$fit)

table(crc_dat$fit)
table(crc_dat$insurance)


# 4. Open the mapping file CRC.R and investigate code. Then source CRC.R to recode data into readable categories

source("CRC.R")


# 5. Check frequency tables for the new variables fit.factor and insurance.factor, both from the "data" object created after sourcing CRC.R
table(data$fit.factor)
table(data$insurance.factor)

# 6. Create a data_subset variable with only columns record_id, calculatedage, fit.factor, insurance.factor
data_subset <- data[,c("record_id","calculatedage","fit.factor","insurance.factor")]

# 6b. Check summary statistics for column value ranges. Filter out obvious outliers using base R
summary(data_subset)
data_subset <- data_subset[data_subset$calculatedage<120,] #set condition

# 7. Use tools from the dplyr package to calculate the average age by FIT result

data_subset |>
  filter(fit.factor %in% c("Yes", "No")) |>
  group_by(fit.factor) |>
  summarise(mean_age = mean(calculatedage, na.rm = TRUE), n = n())


# Recall base R approach for filtering columns and data frames. Both base R syntax and the dplyr "filter()" function use conditional statements, but the syntax differs slightly.

data_subset[data_subset$fit.factor %in% c("Yes", "No"), ]


# 8. Use tools from the ggplot2 package to graph the age distribution by FIT result as boxplots

data_subset |>
  filter(fit.factor %in% c("Yes", "No")) |>
  ggplot(aes(x = fit.factor, y= calculatedage)) + geom_boxplot()


# 10. Using the same approach, calculate the average age by insurance type, and graph the age distribution by insurance type as boxplots


# 11. Use inferential statistics to determine if the fit result is associated with insurance status

fit_ins_table <- table(data_subset$insurance.factor, data_subset$fit.factor)

fit_ins_table

chisq.test(fit_ins_table)

