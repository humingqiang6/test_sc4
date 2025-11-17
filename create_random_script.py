#!/usr/bin/env python3
"""
A Python script that reads the REST API script and saves it to a randomly named .py file.
"""

import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    return random_name + extension

def main():
    # Read the content of the REST API script
    with open('/workspace/rest_api_script.py', 'r', encoding='utf-8') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Write the content to the randomly named file
    with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"REST API script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    main()