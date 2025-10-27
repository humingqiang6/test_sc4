import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        return connection, cursor
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None, None

def generate_random_filename():
    """
    Generate a random Python filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Example connection parameters (these would need to be updated with actual values)
    HOST = "localhost"  # Replace with your host
    DATABASE = "your_database"  # Replace with your database name
    USER = "your_username"  # Replace with your username
    PASSWORD = "your_password"  # Replace with your password
    PORT = 5432  # Default PostgreSQL port
    
    print("Attempting to connect to PostgreSQL...")
    connection, cursor = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if connection:
        # Close the connection and cursor
        cursor.close()
        connection.close()
        print("Connection closed.")
    
    # Generate a random filename and save this script with that name
    random_filename = generate_random_filename()
    print(f"Saving this script as: {random_filename}")

if __name__ == "__main__":
    main()