import os
import random
import string
import shutil

# Read the original VBA macro
with open('/workspace/format_excel_macro.vba', 'r') as f:
    vba_content = f.read()

# Generate a random filename with .vba extension
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'
random_file_path = f'/workspace/{random_name}'

# Write the VBA content to the randomly named file
with open(random_file_path, 'w') as f:
    f.write(vba_content)

print(f"VBA macro saved to randomly named file: {random_file_path}")
print(f"Random filename: {random_name}")