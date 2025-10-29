#!/usr/bin/env python3
"""
Redis key-value setting script
This script connects to a Redis server and sets a key-value pair.
"""

import redis

def set_redis_key_value():
    """Connect to Redis and set a key-value pair"""
    try:
        # Connect to Redis server (default host is localhost, port 6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Test the connection
        r.ping()
        print("Connected to Redis successfully!")
        
        # Set a key-value pair
        key = "example_key"
        value = "example_value"
        r.set(key, value)
        print(f"Set key '{key}' with value '{value}'")
        
        # Retrieve and print the value to confirm
        retrieved_value = r.get(key)
        print(f"Retrieved value for '{key}': {retrieved_value}")
        
        return True
        
    except redis.ConnectionError:
        print("Could not connect to Redis server. Please make sure Redis is running.")
        return False
    except Exception as e:
        print(f"An error occurred: {e}")
        return False

if __name__ == "__main__":
    print("Running Redis key-value setter script...")
    set_redis_key_value()