from user_data_manager import (
    save_user_data_to_random_file,
    load_user_data_from_file,
    add_user_field,
    remove_user_field
)
import os


def demo_user_data_management():
    """
    Demonstrates various ways to use the user data management functions.
    """
    print("=== User Data Management Demo ===\n")
    
    # Example 1: Basic usage
    print("1. Basic usage:")
    user_data = {
        "id": 12345,
        "username": "alice123",
        "email": "alice@example.com",
        "preferences": {
            "theme": "dark",
            "language": "en"
        }
    }
    
    print(f"   Original data: {user_data}")
    
    # Add a field
    add_user_field(user_data, "last_login", "2023-10-01")
    print(f"   After adding last_login: {user_data}")
    
    # Remove a field
    remove_user_field(user_data, "id")
    print(f"   After removing id: {user_data}")
    
    # Save to random file
    filename = save_user_data_to_random_file(user_data)
    print(f"   Data saved to: {filename}")
    
    # Load back from file
    loaded_data = load_user_data_from_file(filename)
    print(f"   Loaded data: {loaded_data}")
    
    # Clean up
    os.remove(filename)
    print(f"   File {filename} removed\n")
    
    # Example 2: Complex nested data
    print("2. Complex nested data:")
    complex_user_data = {
        "profile": {
            "name": "Bob Smith",
            "age": 28,
            "contact": {
                "email": "bob@example.com",
                "phone": "+1-555-0000"
            }
        },
        "settings": {
            "notifications": {
                "email": True,
                "push": False
            },
            "privacy": {
                "profile_visible": True,
                "show_email": False
            }
        }
    }
    
    # Modify nested data
    if "settings" in complex_user_data and "privacy" in complex_user_data["settings"]:
        complex_user_data["settings"]["privacy"]["show_email"] = True
    
    # Save with different extension
    filename2 = save_user_data_to_random_file(complex_user_data, ".userdata")
    print(f"   Complex data saved to: {filename2}")
    
    # Load back
    loaded_complex_data = load_user_data_from_file(filename2)
    print(f"   Loaded complex data: {loaded_complex_data}")
    
    # Clean up
    os.remove(filename2)
    print(f"   File {filename2} removed\n")
    
    # Example 3: Error handling
    print("3. Error handling:")
    try:
        # This should raise an error since we're passing a string instead of dict
        save_user_data_to_random_file("not a dict")
    except TypeError as e:
        print(f"   Caught expected error: {e}")
    
    print("\n=== Demo completed successfully ===")


if __name__ == "__main__":
    demo_user_data_management()