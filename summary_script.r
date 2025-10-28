# R script to load a CSV file and print summary statistics

# Load the CSV file
# Replace 'data.csv' with your actual file path
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print first few rows
print("First 6 rows:")
print(head(data))

# Print dimensions
print(paste("Data Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# If the dataset has numeric columns, calculate additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Additional Statistics for Numeric Columns:")
  numeric_data <- data[, numeric_cols]
  print(paste("Mean of numeric columns:", sapply(numeric_data, mean, na.rm = TRUE)))
  print(paste("Standard deviation of numeric columns:", sapply(numeric_data, sd, na.rm = TRUE)))
}