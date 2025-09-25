#!/usr/bin/env python3
"""
Database connection waiter script
Waits for MySQL database to be ready before starting the Flask application
"""

import time
import sys
import os
import pymysql
from urllib.parse import urlparse

def wait_for_database(database_url, max_attempts=30, delay=2):
    """
    Wait for database to become available
    """
    print(f"Waiting for database to be ready...")
    print(f"Database URL: {database_url}")
    
    # Parse database URL
    parsed = urlparse(database_url)
    
    host = parsed.hostname or 'localhost'
    port = parsed.port or 3306
    user = parsed.username or 'root'
    password = parsed.password or ''
    database = parsed.path.lstrip('/') if parsed.path else ''
    
    for attempt in range(1, max_attempts + 1):
        try:
            print(f"Attempt {attempt}/{max_attempts}: Connecting to {host}:{port}...")
            
            connection = pymysql.connect(
                host=host,
                port=port,
                user=user,
                password=password,
                database=database,
                connect_timeout=5
            )
            
            # Test the connection
            cursor = connection.cursor()
            cursor.execute("SELECT 1")
            cursor.close()
            connection.close()
            
            print("✅ Database is ready!")
            return True
            
        except Exception as e:
            print(f"❌ Database not ready: {e}")
            if attempt < max_attempts:
                print(f"Retrying in {delay} seconds...")
                time.sleep(delay)
            else:
                print("❌ Max attempts reached. Database is not available.")
                return False
    
    return False

def main():
    """
    Main function
    """
    database_url = os.environ.get('DATABASE_URL', 'mysql+pymysql://test_user:test_password@db:3306/hiring_test_db')
    
    # Remove the mysql+pymysql:// prefix if present for PyMySQL
    if database_url.startswith('mysql+pymysql://'):
        database_url = database_url.replace('mysql+pymysql://', 'mysql://')
    
    if wait_for_database(database_url):
        print("🚀 Starting Flask application...")
        # Import and run the Flask app
        os.system("python run.py")
    else:
        print("💥 Failed to connect to database. Exiting.")
        sys.exit(1)

if __name__ == "__main__":
    main()