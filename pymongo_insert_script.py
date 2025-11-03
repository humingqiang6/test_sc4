import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Create the content for the randomly named Python file with a PyMongo example
script_content = f'''# Auto-generated PyMongo script
import pymongo
import random
import string

# Connect to MongoDB
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    db = client["sample_db"]
    collection = db["sample_collection"]

    # Insert a document
    document = {{
        "name": "Auto-generated",
        "type": "test_document",
        "created_at": "2023-01-01T00:00:00Z",
        "random_value": random.randint(1, 1000),
        "description": "This is an example document inserted using PyMongo"
    }}

    result = collection.insert_one(document)
    print(f"Auto-generated document inserted with ID: {{result.inserted_id}}")
    
    # Find and print the inserted document
    inserted_doc = collection.find_one({{"_id": result.inserted_id}})
    print(f"Inserted document: {{inserted_doc}}")
    
except Exception as e:
    print(f"Error occurred: {{e}}")
    print("Note: Make sure MongoDB is running on your system")
'''

# Generate a random filename and save the script
random_filename = generate_random_filename()

with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"PyMongo script saved to randomly named file: {random_filename}")