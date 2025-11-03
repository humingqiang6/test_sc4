import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/access a database
    db = client["sample_db"]
    
    # Create/access a collection
    collection = db["sample_collection"]
    
    # Create a sample document to insert
    sample_document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "timestamp": "2023-01-01T00:00:00Z",
        "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Verify the insertion by finding the document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Inserted document: {inserted_doc}")
    
    # Create the content for the randomly named Python file
    script_content = f'''# Auto-generated PyMongo script
import pymongo
import random
import string

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")
db = client["sample_db"]
collection = db["sample_collection"]

# Insert a document
document = {{
    "name": "Auto-generated",
    "type": "test_document",
    "created_at": "2023-01-01T00:00:00Z",
    "random_value": random.randint(1, 1000)
}}

result = collection.insert_one(document)
print(f"Auto-generated document inserted with ID: {{result.inserted_id}}")
'''
    
    # Generate a random filename and save the script
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filename}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please make sure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")