import sqlite3
import random
import string

def create_table():
    # Generate a random table name
    table_name = 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    
    # Create a table with some example columns
    create_table_query = f'''
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        age INTEGER,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    '''
    
    cursor.execute(create_table_query)
    
    # Commit the changes and close the connection
    conn.commit()
    print(f"Table '{table_name}' created successfully!")
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'john@example.com', 30),
        ('Jane Smith', 'jane@example.com', 25),
        ('Bob Johnson', 'bob@example.com', 35)
    ]
    
    insert_query = f"INSERT INTO {table_name} (name, email, age) VALUES (?, ?, ?)"
    cursor.executemany(insert_query, sample_data)
    
    conn.commit()
    print("Sample data inserted successfully!")
    
    # Fetch and display the data
    cursor.execute(f"SELECT * FROM {table_name}")
    rows = cursor.fetchall()
    
    print(f"\nData in table '{table_name}':")
    for row in rows:
        print(row)
    
    conn.close()

if __name__ == "__main__":
    create_table()