import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables from .env file if it exists
load_dotenv()

def execute_select_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # These can be configured through environment variables or directly in the code
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database_name')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - replace this with your actual query
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            
            # Execute the SELECT query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            # Print the records
            print(f"Total number of records: {len(records)}")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")

def execute_custom_select_query(query, params=None):
    """
    Execute a custom SELECT query with optional parameters
    
    Args:
        query (str): The SELECT query to execute
        params (tuple, optional): Parameters for the query
    
    Returns:
        list: Query results
    """
    connection = None
    cursor = None
    results = []
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database_name')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            cursor.execute(query, params or ())
            
            results = cursor.fetchall()
            column_names = [desc[0] for desc in cursor.description]
            
            print(f"Query executed successfully: {query}")
            print(f"Columns: {column_names}")
            print(f"Records returned: {len(results)}")
            
            for row in results:
                print(row)
    
    except Error as e:
        print(f"Error while executing query: {e}")
        
    finally:
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            
    return results

if __name__ == "__main__":
    print("MySQL SELECT Query Executor")
    print("=" * 30)
    
    # Example 1: Using the default function
    print("\nExample 1: Default SELECT query")
    execute_select_query()
    
    # Example 2: Using a custom SELECT query
    print("\nExample 2: Custom SELECT query")
    custom_query = "SELECT * FROM information_schema.tables WHERE table_schema = %s LIMIT 5;"
    execute_custom_select_query(custom_query, (os.getenv('DB_NAME', 'information_schema'),))