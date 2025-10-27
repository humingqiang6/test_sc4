import json
import random
import string

# Define a User class (similar to Rust struct)
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age
    
    def to_dict(self):
        return {
            "name": self.name,
            "age": self.age
        }

# Create a new User instance
user = User("Alice", 30)

# Generate a random filename
random_filename = "user_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"

# Save user data to the file
with open(random_filename, 'w') as f:
    json.dump(user.to_dict(), f, indent=2)

print(f"User data saved to file: {random_filename}")
print(f"User info: Name: {user.name}, Age: {user.age}")