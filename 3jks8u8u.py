import cv2
import numpy as np
import os
import random
import string

def load_and_process_image(image_path):
    """
    Load an image using OpenCV, process it (without display), and save this script to a randomly named .py file
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Instead of displaying, just print image information
    height, width, channels = image.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    
    # Create a random filename for this script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Save this script to the randomly named file
    with open(random_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_name}")

if __name__ == "__main__":
    # For this example, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a simple test image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image
        test_image = np.zeros((300, 300, 3), dtype=np.uint8)
        test_image[:, :100] = [255, 0, 0]      # Blue region
        test_image[:, 100:200] = [0, 255, 0]   # Green region
        test_image[:, 200:] = [0, 0, 255]      # Red region
        cv2.imwrite(test_image_path, test_image)
        print(f"Created test image: {test_image_path}")
    
    # Load and process the image
    load_and_process_image(test_image_path)