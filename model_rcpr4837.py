import tensorflow as tf

# Create a simple Keras model with one dense layer
model = tf.keras.Sequential([
    tf.keras.layers.Dense(10, activation='relu', input_shape=(5,))
])

print('Model created successfully')
print(model.summary())
