import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create a database
        db = client["sample_db"]
        
        # Create a collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_script():
    """Create a new Python script with random name that contains PyMongo insertion code"""
    random_filename = generate_random_filename()
    
    script_content = f'''import pymongo
import random
import string

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create a database
        db = client["sample_db"]
        
        # Create a collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {{
            "name": "Jane Smith",
            "email": "jane.smith@example.com",
            "age": 25,
            "city": "San Francisco",
            "random_id": "{random.randint(1000, 9999)}",
            "timestamp": "2023-06-15T10:30:00Z"
        }}
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {{result.inserted_id}}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({{"_id": result.inserted_id}})
        print(f"Inserted document: {{inserted_doc}}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {{e}}")
        return None

if __name__ == "__main__":
    print("Running PyMongo insertion script...")
    insert_document()
'''
    
    # Write the script to a randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Created new PyMongo script: {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Running main script to create a random PyMongo file...")
    random_script_name = create_random_script()
    print(f"Successfully created: {random_script_name}")