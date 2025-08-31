import hashlib
import re
import time
import json

# Bug 1: Weak hashing algorithm without salt
def hash_password(password):
    return hashlib.md5(password.encode()).hexdigest()

# Bug 2: Extremely weak email validation
def validate_email(email):
    return '@' in email  # Bug 3: No proper regex validation

# Bug 4: Potential infinite loop
def retry_operation(operation, max_retries=3):
    attempts = 0
    while attempts <= max_retries:  # Bug 5: Off-by-one error
        try:
            return operation()
        except Exception as e:
            attempts += 1
            print(f"Attempt {attempts} failed: {e}")
            time.sleep(1)  # Bug 6: No exponential backoff
    
    raise Exception("Max retries exceeded")

# Bug 7: Memory inefficient for large datasets
def process_large_dataset(data_list):
    results = []
    for item in data_list:
        # Bug 8: Inefficient deep copy
        processed_item = json.loads(json.dumps(item))
        processed_item['processed_at'] = time.time()
        results.append(processed_item)
    return results

# Bug 9: Resource leak
class DatabaseManager:
    def __init__(self, db_path):
        self.db_path = db_path
        self.connections = []
    
    def get_connection(self):
        import sqlite3
        conn = sqlite3.connect(self.db_path)
        self.connections.append(conn)  # Bug 10: Connections never cleaned up
        return conn
    
    # Bug 11: Missing __del__ method or context manager