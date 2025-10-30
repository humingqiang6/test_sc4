import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def main():
    # Source file (the VBA macro we created)
    source_file = "ExcelSheetFormatter.bas"
    
    # Generate a random .vba filename
    random_filename = generate_random_vba_filename()
    
    # Copy the source file to the new random filename with .vba extension
    shutil.copy(source_file, random_filename)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    main()