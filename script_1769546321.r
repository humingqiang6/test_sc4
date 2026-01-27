# Load CSV file and print summary statistics

# Set working directory (optional - adjust as needed)
# setwd("/path/to/your/directory")

# Read CSV file - replace 'data.csv' with your actual file name
data <- read.csv("data.csv")

# Print basic summary statistics
cat("=== Summary Statistics ===\n\n")
print(summary(data))

cat("\n=== Structure of Data ===\n\n")
str(data)

cat("\n=== Dimension of Data ===\n\n")
cat("Rows:", nrow(data), "\n")
cat("Columns:", ncol(data), "\n")

# Additional statistical information if needed
cat("\n=== Column Names ===\n\n")
print(names(data))