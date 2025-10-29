import psycopg2
from psycopg2 import sql
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"postgres_script_{random_name}.py"

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host (str): PostgreSQL server host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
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
        
        print("Successfully connected to PostgreSQL!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def test_connection():
    """Test the PostgreSQL connection with sample data"""
    # Example connection parameters (these would need to be updated with actual values)
    host = "localhost"  # or your PostgreSQL server address
    database = "your_database_name"
    user = "your_username"
    password = "your_password"
    
    # Connect to PostgreSQL
    conn = connect_to_postgres(host, database, user, password)
    
    if conn:
        try:
            # Create a cursor object
            cursor = conn.cursor()
            
            # Execute a simple query
            cursor.execute("SELECT version();")
            db_version = cursor.fetchone()
            print(f"PostgreSQL database version: {db_version[0]}")
            
            # Close cursor and connection
            cursor.close()
            conn.close()
            print("PostgreSQL connection is closed.")
            
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            if conn:
                conn.close()
        except Exception as e:
            print(f"Unexpected error: {e}")
            if conn:
                conn.close()

if __name__ == "__main__":
    print("Testing PostgreSQL connection...")
    test_connection()
    
    # Generate and show a random filename
    random_filename = generate_random_filename()
    print(f"\nRandom filename generated: {random_filename}")