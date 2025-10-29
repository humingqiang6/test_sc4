import mysql.connector
from mysql.connector import Error
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_mysql_select_script():
    """Create a Python script that executes a SELECT query on MySQL"""
    script_content = '''import mysql.connector
from mysql.connector import Error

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
            print("\\nRecords:")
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

if __name__ == "__main__":
    execute_mysql_select()
'''
    return script_content

def main():
    # Generate the MySQL SELECT script content
    script_content = create_mysql_select_script()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"MySQL SELECT script has been created and saved as: {random_filename}")

if __name__ == "__main__":
    main()