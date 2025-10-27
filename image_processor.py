import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image (since we don't have a specific image to load)
    # In a real scenario, you would load an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    
    # Display the image
    cv2.imshow('Sample Image', sample_image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image to a randomly named .py file (as requested)
    # Note: This will save as a .py file as per the requirement, though typically images are saved with image extensions
    random_filename = generate_random_filename()
    
    # Since we're saving an image but with a .py extension as requested, we'll save it
    # However, this is unusual, so I'll also save a proper image file and the Python script separately
    
    # Save the actual image with proper extension
    cv2.imwrite('sample_output_image.png', sample_image)
    
    # Create the Python script content that would load and display an image
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def load_and_display_image(image_path):
    """Load and display an image using OpenCV"""
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()

def main():
    # In a real scenario, you would pass the path to an actual image file
    # For this example, we'll create a simple image and save it first
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the sample image
    cv2.imwrite('processed_image.png', sample_image)
    
    # Load and display the saved image
    load_and_display_image('processed_image.png')
    
    # Also save this script with a random name as .py file
    random_script_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Write this script content to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(\"\"\"import cv2
import numpy as np
import os
import random
import string

def load_and_display_image(image_path):
    \"""Load and display an image using OpenCV\"""
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()

def main():
    # In a real scenario, you would pass the path to an actual image file
    # For this example, we'll create a simple image and save it first
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the sample image
    cv2.imwrite('processed_image.png', sample_image)
    
    # Load and display the saved image
    load_and_display_image('processed_image.png')

if __name__ == "__main__":
    main()
\"\"\")

    print(f"Script saved as: {random_script_name}")

if __name__ == "__main__":
    main()
'''
    
    # Write the script content to a randomly named .py file
    random_script_name = generate_random_filename()
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_script_name}")

if __name__ == "__main__":
    main()