import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 32, 18, 47, 22, 35, 29, 53],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 65000, 32000, 80000, 45000, 70000, 55000, 90000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - for example, people with age > 30
filtered_df = df[df['Age'] > 30]

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Create the content to save
script_content = f'''# Filtered DataFrame saved to file
import pandas as pd

# Filtered data where Age > 30
filtered_data = {filtered_df.to_dict(orient='records')}

# Convert back to DataFrame
filtered_df = pd.DataFrame(filtered_data)

print("Filtered DataFrame:")
print(filtered_df)
'''

# Save the filtered DataFrame to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Filtered DataFrame saved to: {random_filename}")
print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 30):")
print(filtered_df)