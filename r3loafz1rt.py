# Filtered DataFrame saved to file
import pandas as pd

# Filtered data where Age > 30
filtered_data = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 65000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 80000}, {'Name': 'Frank', 'Age': 35, 'City': 'Berlin', 'Salary': 70000}, {'Name': 'Henry', 'Age': 53, 'City': 'Rome', 'Salary': 90000}]

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame:")
print(filtered_df)
