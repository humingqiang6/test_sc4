import mysql.connector
from mysql.connector import Error
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def execute_mysql_select():
    """
    Function to connect to MySQL database and execute a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters - these should be updated with your actual DB credentials
        config = {
            'host': 'localhost',  # or your MySQL server IP
            'database': 'your_database_name',
            'user': 'your_username',
            'password': 'your_password',
            'port': 3306  # default MySQL port
        }
        
        # Establish connection
        connection = mysql.connector.connect(**config)
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - modify this as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("\nRecords:")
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

def main():
    print("Executing MySQL SELECT query...")
    execute_mysql_select()
    
    # Generate and save this script with a random name
    random_filename = generate_random_filename()
    print(f"This script could be saved with the random name: {random_filename}")

if __name__ == "__main__":
    main()