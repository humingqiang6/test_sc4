import cv2
import numpy as np

# Create a test image
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 0, 0]  # Blue background

# Draw some shapes to make it more interesting
cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)  # Red circle

# Add text
cv2.putText(img, 'TEST IMAGE', (60, 160), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)

# Save the image
cv2.imwrite('test_image.jpg', img)
print("Test image created: test_image.jpg")