import os
import random
import string

# Read the MATLAB function content
with open('calculate_mean.m', 'r') as f:
    content = f.read()

# Generate a random filename with .m extension
random_name = 'func_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.m'

# Write the content to the new file with random name
with open(random_name, 'w') as f:
    f.write(content)

print(f"Function saved to file: {random_name}")