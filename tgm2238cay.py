#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string


def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"


def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=5000)
        
        # Create/access a database
        db = client['sample_database']
        
        # Create/access a collection
        collection = db['sample_collection']
        
        # Create a sample document to insert
        sample_document = {
            'name': 'John Doe',
            'email': 'john.doe@example.com',
            'age': 30,
            'city': 'New York',
            'timestamp': '2023-01-01T00:00:00Z'
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
    except Exception as e:
        print(f"Could not connect to MongoDB: {e}")
        print("Creating a random file without inserting document...")
        return None


if __name__ == "__main__":
    # Insert a document
    inserted_id = insert_document()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    print(f"Document was inserted with ID: {inserted_id}")