import cv2
import numpy as np
import os

def process_image():
    # Load an image
    image = cv2.imread("sample_image.jpg")
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    print(f"Loaded image with shape: {{image.shape}}")
    
    # In a headless environment, skip display
    print("Skipping image display...")
    
    # Save image with a different name
    cv2.imwrite("output_image.jpg", image)
    print("Image saved as output_image.jpg")

if __name__ == "__main__":
    process_image()
