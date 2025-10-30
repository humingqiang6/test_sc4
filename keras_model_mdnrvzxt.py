import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(64, activation='relu', input_shape=(10,)),  # One dense layer with 64 units
    layers.Dense(1, activation='sigmoid')  # Output layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='binary_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

# Example of how to use the model
import numpy as np
# Generate dummy data for demonstration
x_train = np.random.random((1000, 10))
y_train = np.random.randint(2, size=(1000, 1))

# Train the model briefly
model.fit(x_train, y_train, epochs=5, batch_size=32, verbose=1)

# Save the model (optional)
# model.save('my_model.h5')