import random
import string
import os

def save_script_to_random_file():
    """
    Function to save the API script to a randomly named .py file
    """
    # Read the content of the API script
    with open('/workspace/api_script.py', 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    random_filepath = os.path.join('/workspace', random_filename)
    
    # Write the content to the randomly named file
    with open(random_filepath, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    save_script_to_random_file()