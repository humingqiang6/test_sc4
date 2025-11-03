import json
import random
import string
import os


def save_user_data_to_random_file(user_data, file_extension=".json"):
    """
    Manipulates a user data dictionary and saves it to a file with a random name.
    
    Args:
        user_data (dict): Dictionary containing user data
        file_extension (str): Extension for the output file (default is .json)
    
    Returns:
        str: The name of the file where the data was saved
    """
    # Validate input
    if not isinstance(user_data, dict):
        raise TypeError("user_data must be a dictionary")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    filename = f"{random_name}{file_extension}"
    
    # Save the dictionary to the file
    with open(filename, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, indent=4, ensure_ascii=False)
    
    return filename


def load_user_data_from_file(filename):
    """
    Loads user data from a JSON file.
    
    Args:
        filename (str): Name of the file to load data from
    
    Returns:
        dict: The user data loaded from the file
    """
    with open(filename, 'r', encoding='utf-8') as file:
        return json.load(file)


def add_user_field(user_data, field_name, value):
    """
    Adds or updates a field in the user data dictionary.
    
    Args:
        user_data (dict): The user data dictionary to modify
        field_name (str): The name of the field to add/update
        value: The value to assign to the field
    
    Returns:
        dict: The updated user data dictionary
    """
    user_data[field_name] = value
    return user_data


def remove_user_field(user_data, field_name):
    """
    Removes a field from the user data dictionary.
    
    Args:
        user_data (dict): The user data dictionary to modify
        field_name (str): The name of the field to remove
    
    Returns:
        dict: The updated user data dictionary
    """
    if field_name in user_data:
        del user_data[field_name]
    return user_data


# Example usage
if __name__ == "__main__":
    # Create sample user data
    user_info = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30,
        "city": "New York"
    }
    
    print("Original user data:", user_info)
    
    # Add a new field
    add_user_field(user_info, "phone", "+1-555-1234")
    print("After adding phone:", user_info)
    
    # Remove a field
    remove_user_field(user_info, "city")
    print("After removing city:", user_info)
    
    # Save to a file with random name
    saved_filename = save_user_data_to_random_file(user_info)
    print(f"User data saved to: {saved_filename}")
    
    # Load the data back from the file
    loaded_data = load_user_data_from_file(saved_filename)
    print(f"Loaded data from {saved_filename}:", loaded_data)
    
    # Clean up - remove the test file
    os.remove(saved_filename)
    print(f"Test file {saved_filename} removed.")