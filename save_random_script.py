import random
import string
import os

def save_to_random_py_file():
    """
    Read the OpenCV script and save it to a randomly named .py file
    """
    # Read the content of the OpenCV script
    with open('/workspace/opencv_script.py', 'r') as f:
        script_content = f.read()
    
    # Generate a random filename with .py extension
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    random_filename = f"{random_name}.py"
    
    # Save the content to the new random filename
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(script_content)
    
    print(f"OpenCV script saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_to_random_py_file()