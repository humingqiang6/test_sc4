# Filtered DataFrame saved to this file
import pandas as pd

# Data for filtered DataFrame (Age < 30)
filtered_data = {'Name': ['Alice', 'David', 'Eve', 'Henry'], 'Age': [25, 28, 22, 29], 'City': ['New York', 'Tokyo', 'Sydney', 'Rome'], 'Salary': [50000, 55000, 45000, 58000]}

df_filtered = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df_filtered)
