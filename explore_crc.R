
# 1. Import the data set with read.csv() function and check
# with View() (or click data frame from Environment)


# 2. Get basic info about the data set with functions
# dim(), colnames(), str(), head()


# 3. Create a subset of the CRC data set with only columns
# record_id, createdt, calculatedage, gender, county


# 4. Pull the age column from the data set and run summary stats


# 5. Create a function to perform summary stats on a column


# 6. Compare with this explicit function definition, which takes an optional digit argument.

summarize_col <- function(x, digits = 2) {
  round(c(mean = mean(x, na.rm = TRUE),
          median = median(x, na.rm = TRUE),
          n = length(x)),
        digits)
}

summarize_col(crc$calculatedage, digits=4)
