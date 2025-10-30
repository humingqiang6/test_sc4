import cv2
import numpy as np
import random
import string

# Create a sample image with OpenCV
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 255, 255]  # White background

# Draw some shapes to make the image more interesting
cv2.rectangle(img, (50, 50), (250, 100), (0, 255, 0), -1)  # Green rectangle
cv2.circle(img, (150, 200), 50, (255, 0, 0), -1)  # Blue circle
cv2.putText(img, 'Sample Image', (70, 270), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)

# Save the sample image
cv2.imwrite('sample.jpg', img)
print("Sample image created: sample.jpg")