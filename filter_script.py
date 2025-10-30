import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 32, 18, 47, 22, 38, 31, 29],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin', 'Sydney', 'Toronto', 'Madrid'],
    'Salary': [50000, 65000, 30000, 80000, 45000, 70000, 55000, 60000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)
print("\n")

# Filter the DataFrame - for example, people with age less than 30
filtered_df = df[df['Age'] < 30]

print("Filtered DataFrame (Age < 30):")
print(filtered_df)
print("\n")

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create the content for the new .py file
file_content = f"""# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame (Age < 30)
filtered_data = {filtered_df.to_dict('records')}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame loaded from generated file:")
print(filtered_df)
"""

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"Filtered DataFrame saved to: {random_filename}")
print(f"File exists: {os.path.exists(random_filename)}")