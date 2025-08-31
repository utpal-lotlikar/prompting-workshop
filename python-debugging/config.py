import os
import json

def get_config():
    # Bug 1: No environment validation
    return {
        'port': int(os.getenv('PORT')),  # Bug 2: TypeError if PORT is None
        'database': {
            'path': os.getenv('DB_PATH'),  # Bug 3: Could be None
            'timeout': int(os.getenv('DB_TIMEOUT'))  # Bug 4: TypeError if None
        },
        'jwt_secret': os.getenv('JWT_SECRET'),  # Bug 5: Critical security config could be None
        'log_level': os.getenv('LOG_LEVEL', 'INFO')
    }

# Bug 6: Blocking I/O operation
def load_config_from_file(file_path):
    with open(file_path, 'r') as f:  # Bug 7: No file existence check
        config_data = f.read()
    return json.loads(config_data)  # Bug 8: No JSON parsing error handling

# Bug 9: Mutable default argument
def merge_configs(base_config, override_config={}):
    for key, value in override_config.items():
        base_config[key] = value  # Bug 10: Modifies original dict
    return base_config