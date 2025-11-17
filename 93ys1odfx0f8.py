#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file.
"""

import requests
import json
import random
import string

def call_rest_api():
    """
    Calls a REST API and saves the response to a file
    """
    # Using JSONPlaceholder as a sample API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API call
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print(f"Successfully called API: {api_url}")
            print(f"Status Code: {response.status_code}")
            
            # Parse the JSON response
            data = response.json()
            
            # Generate a random filename
            random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".json"
            
            # Save the response to a file
            with open(random_filename, 'w', encoding='utf-8') as f:
                json.dump(data, f, indent=2)
            
            print(f"Response saved to: {random_filename}")
            return random_filename
        else:
            print(f"Failed to call API: {api_url}")
            print(f"Status Code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while calling the API: {e}")
        return None
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()