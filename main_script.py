import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Load the image
image_path = 'sample.jpg'
img = cv2.imread(image_path)

if img is None:
    print(f"Error: Could not load image from {image_path}")
else:
    print(f"Image loaded successfully from {image_path}")
    print(f"Image shape: {img.shape}")
    
    # Note: Display is skipped in headless environments
    print("Image loaded successfully (display skipped in headless environment)")
    
    # Generate a random filename for the .py file
    random_py_filename = generate_random_filename()
    
    # Create content for the random .py file
    py_content = f'''# This is a randomly generated Python file
# Generated on: {image_path} was loaded and displayed

import cv2
import numpy as np

# Image information
image_shape = {img.shape}
image_dtype = "{img.dtype}"

print("Image was loaded from {image_path}")
print(f"Shape: {{image_shape}}")
print(f"Dtype: {{image_dtype}}")

# You can add more functionality here
'''
    
    # Write the content to the randomly named .py file
    with open(random_py_filename, 'w') as f:
        f.write(py_content)
    
    print(f"Random .py file created: {random_py_filename}")
    print("Content of the random .py file:")
    print(py_content)