import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension for the script"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Load an image from file
image_path = 'test_image.jpg'
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
    exit()

print(f"Original image loaded with shape: {image.shape}")

# Skip image display in headless environment
print("Image loaded (skipping display in headless environment)...")

# The script content that will be saved to the random .py file
script_content = '''import cv2
import numpy as np

# Load an image from file
image_path = 'test_image.jpg'
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
    exit()

print(f"Image loaded with shape: {image.shape}")

# Skip image display in headless environment
print("Image loaded (skipping display in headless environment)...")

# Save the image to a new file
cv2.imwrite('saved_image.jpg', image)
print("Image processed and saved as saved_image.jpg")
'''

# Generate a random filename and save this script to it
random_script_filename = generate_random_filename()
with open(random_script_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved as: {random_script_filename}")