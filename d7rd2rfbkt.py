#!/usr/bin/env python3
"""
PyMongo script to insert a document into MongoDB
This script will save itself to a randomly named .py file
"""

from pymongo import MongoClient
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    # Connect to MongoDB (assuming default localhost:27017)
    client = MongoClient('mongodb://localhost:27017/')
    
    # Create/access database
    db = client['test_database']
    
    # Create/access collection
    collection = db['test_collection']
    
    # Document to insert
    document = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York",
        "timestamp": "2023-01-01T00:00:00Z"
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

def save_to_random_file():
    """Save this script to a randomly named .py file"""
    # Get the current script content
    current_script_path = __file__
    with open(current_script_path, 'r') as f:
        script_content = f.read()
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Save to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, save this script to a randomly named file
    random_file = save_to_random_file()
    
    # Then, insert the document
    inserted_id = insert_document()
    print(f"Successfully inserted document with ID: {inserted_id}")