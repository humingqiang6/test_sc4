# Auto-generated PyMongo script
import pymongo
import random
import string

# Connect to MongoDB
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    db = client["sample_db"]
    collection = db["sample_collection"]

    # Insert a document
    document = {
        "name": "Auto-generated",
        "type": "test_document",
        "created_at": "2023-01-01T00:00:00Z",
        "random_value": random.randint(1, 1000),
        "description": "This is an example document inserted using PyMongo"
    }

    result = collection.insert_one(document)
    print(f"Auto-generated document inserted with ID: {result.inserted_id}")
    
    # Find and print the inserted document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Inserted document: {inserted_doc}")
    
except Exception as e:
    print(f"Error occurred: {e}")
    print("Note: Make sure MongoDB is running on your system")
