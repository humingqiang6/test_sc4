import json
import random
import string
import os


def save_user_data(user_dict, directory="./user_data/"):
    """
    Manipulates a user data dictionary and saves it to a file with a random name.
    
    Args:
        user_dict (dict): Dictionary containing user data
        directory (str): Directory where to save the file (default: "./user_data/")
    
    Returns:
        str: The full path of the saved file
    """
    # Create directory if it doesn't exist
    os.makedirs(directory, exist_ok=True)
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    file_path = os.path.join(directory, f"{random_filename}.json")
    
    # Manipulate the user dictionary if needed
    # For example, add a timestamp or ID if not present
    if 'id' not in user_dict:
        user_dict['id'] = random_filename
    
    if 'created_at' not in user_dict:
        from datetime import datetime
        user_dict['created_at'] = datetime.now().isoformat()
    
    # Save the dictionary to the file
    with open(file_path, 'w', encoding='utf-8') as file:
        json.dump(user_dict, file, ensure_ascii=False, indent=4)
    
    return file_path


def load_user_data(file_path):
    """
    Loads user data from a JSON file.
    
    Args:
        file_path (str): Path to the JSON file
    
    Returns:
        dict: The user data dictionary
    """
    with open(file_path, 'r', encoding='utf-8') as file:
        return json.load(file)


# Example usage
if __name__ == "__main__":
    # Example user data
    user_data = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York"
    }
    
    # Save user data to a file with random name
    saved_file_path = save_user_data(user_data)
    print(f"User data saved to: {saved_file_path}")
    
    # Load the data back to verify
    loaded_data = load_user_data(saved_file_path)
    print("Loaded user data:")
    print(json.dumps(loaded_data, indent=2))