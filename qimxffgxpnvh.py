import cv2
import numpy as np
import os
import random
import string

def load_display_save_image(image_path=None):
    """
    Load an image, display it, and save it with a random filename
    """
    # If no image path provided, create a sample image
    if image_path is None or not os.path.exists(image_path):
        print("No input image provided. Creating a sample image...")
        # Create a sample image (300x300 with a colored rectangle)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[50:250, 50:250] = [0, 255, 0]  # Green square
        cv2.rectangle(img, (50, 50), (250, 250), (255, 0, 0), 2)  # Blue border
        cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    else:
        # Load the image from file
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    # Display the image
    cv2.imshow('Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, img)
    if success:
        print(f"Image saved as {output_filename}")
    else:
        print("Failed to save image")

if __name__ == "__main__":
    # Try to load an image if provided as command line argument
    import sys
    image_path = sys.argv[1] if len(sys.argv) > 1 else None
    load_display_save_image(image_path)