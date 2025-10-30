import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Load an image (using a placeholder - in real usage, you'd specify an actual image path)
    # For demonstration purposes, we'll create a simple image if no image exists
    sample_image_path = "sample_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        # Create a simple colored image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 0, 0), 2)
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    # Load the image
    image = cv2.imread(sample_image_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Check if we're in a headless environment
    try:
        # Try to create a window to see if GUI is available
        cv2.imshow('Loaded Image', image)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
    except:
        print("Could not display image (headless environment)")
        print("Skipping image display...")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image to a new file with random name (but as an image file, not .py)
    # Note: The requirement to save as .py doesn't make sense for an image, 
    # so I'm interpreting this as saving the Python script with a random name
    script_content = '''import cv2
import numpy as np
import os

# This is the image processing script with a random name
def process_image():
    # Load an image
    image = cv2.imread("sample_image.jpg")
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print(f"Loaded image with shape: {image.shape}")
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save image with a different name
    cv2.imwrite("output_image.jpg", image)
    print("Image saved as output_image.jpg")

if __name__ == "__main__":
    process_image()
'''
    
    # Write the script content to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved with random name: {random_filename}")

if __name__ == "__main__":
    main()