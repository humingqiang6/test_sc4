import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

# Load an image from file
image_path = 'test_image.jpg'
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
    exit()

print(f"Original image loaded with shape: {image.shape}")

# Display the image
cv2.imshow('Original Image', image)

# Wait for a key press and close the window
print("Press any key on the image window to continue...")
cv2.waitKey(0)
cv2.destroyAllWindows()

# Generate a random filename and save the image
random_filename = generate_random_filename()
cv2.imwrite(random_filename, image)

print(f"Image saved as: {random_filename}")