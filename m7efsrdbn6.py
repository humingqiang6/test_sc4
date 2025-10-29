import cv2
import numpy as np

# Load an image from file
image_path = 'test_image.jpg'
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
    exit()

print(f"Image loaded with shape: {image.shape}")

# Display the image
cv2.imshow('Image', image)

# Wait for a key press and close the window
print("Press any key on the image window to continue...")
cv2.waitKey(0)
cv2.destroyAllWindows()

# Save the image to a new file
cv2.imwrite('saved_image.jpg', image)
print("Image processed and saved as saved_image.jpg")
