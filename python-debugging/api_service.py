from flask import Flask, request, jsonify
import sqlite3
import threading
from config import get_config
from utils import hash_password, validate_email

app = Flask(__name__)

# Bug 1: Global variable with threading issues
db_connection = None

def connect_db():
    global db_connection
    config = get_config()
    # Bug 2: No connection pooling, creates new connection each time
    db_connection = sqlite3.connect(config['database']['path'])
    return db_connection

# Bug 3: No connection cleanup, memory leak
@app.route('/api/users', methods=['POST'])
def create_user():
    data = request.json
    email = data['email']  # Bug 4: KeyError if 'email' missing
    password = data['password']  # Bug 5: KeyError if 'password' missing
    
    # Bug 6: No input validation
    hashed_password = hash_password(password)
    
    conn = connect_db()
    cursor = conn.cursor()
    
    # Bug 7: SQL injection vulnerability
    query = f"INSERT INTO users (email, password) VALUES ('{email}', '{hashed_password}')"
    
    try:
        cursor.execute(query)
        conn.commit()
        return jsonify({'success': True, 'user_id': cursor.lastrowid})
    except Exception as e:
        print(f"Error: {e}")  # Bug 8: Poor error logging
        return jsonify({'error': 'Internal server error'}), 500
    # Bug 9: Connection never closed

@app.route('/api/users/<user_id>', methods=['GET'])
def get_user(user_id):
    conn = connect_db()
    cursor = conn.cursor()
    
    # Bug 10: SQL injection vulnerability
    query = f"SELECT * FROM users WHERE id = {user_id}"
    
    cursor.execute(query)
    result = cursor.fetchone()
    
    # Bug 11: Assignment instead of comparison
    if result = None:  # SyntaxError
        return jsonify({'error': 'User not found'}), 404
    
    return jsonify({
        'id': result[0],
        'email': result[1],
        'password': result[2]  # Bug 12: Exposing password hash
    })

# Bug 13: No error handling for startup
if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)  # Bug 14: Debug mode in production