# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame (Age < 30)
filtered_data = [{'Name': 'Alice', 'Age': 25, 'City': 'New York', 'Salary': 50000}, {'Name': 'Charlie', 'Age': 18, 'City': 'Paris', 'Salary': 30000}, {'Name': 'Eva', 'Age': 22, 'City': 'Berlin', 'Salary': 45000}, {'Name': 'Henry', 'Age': 29, 'City': 'Madrid', 'Salary': 60000}]

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from generated file:")
print(filtered_df)
