import random
import string
import os

def generate_random_vba_file():
    # Read the VBA code from the text file
    with open('/workspace/vba_fill_cells.txt', 'r') as f:
        vba_code = f.read()
    
    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    random_filename = f"{random_name}.vba"
    
    # Save the VBA code to the randomly named file
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(vba_code)
    
    print(f"VBA code saved to: /workspace/{random_filename}")
    return random_filename

# Generate the random .vba file
random_vba_file = generate_random_vba_file()