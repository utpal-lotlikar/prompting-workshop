# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Module Overview

This is a Python Flask microservice debugging exercise with intentionally buggy code for learning purposes. The service implements user authentication and data processing with various production-grade issues.

## Architecture

**Core Components:**
- `api_service.py` - Flask REST API with user endpoints and database operations
- `config.py` - Environment configuration and settings management
- `utils.py` - Helper functions for password hashing, validation, data processing, and database management

**Dependencies:**
- Flask for HTTP server
- Flask-CORS for cross-origin requests
- python-dotenv for environment variable management
- SQLite database (via sqlite3 module)
- Standard library modules: hashlib, threading, json, os, re, time

## Key Bug Categories

**Security Issues:**
- SQL injection vulnerabilities in user queries
- Weak MD5 password hashing without salt
- Password hash exposure in API responses
- Poor email validation
- Debug mode enabled in production

**Performance Problems:**
- Memory leaks with global database connections
- No connection pooling or cleanup
- Threading issues with global variables
- Inefficient deep copying in data processing
- Resource leaks in DatabaseManager class

**Error Handling:**
- Missing input validation and KeyError handling
- Poor exception logging
- No graceful error recovery
- Assignment operator instead of comparison (syntax error)

**Configuration Issues:**
- Missing environment variable validation
- TypeError when environment variables are None
- Mutable default arguments
- No file existence checks

## Development Commands

### Using uv (recommended)
```bash
# Install uv if not available
pip install uv

# Create virtual environment and install dependencies
uv venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate
uv pip install -r requirements.txt

# Install development dependencies
uv pip install -e ".[dev]"

# Run the Flask service
uv run python api_service.py

# Run with environment variables
PORT=5000 DB_PATH=./app.db JWT_SECRET=secret uv run python api_service.py

# Code formatting and linting
uv run black .
uv run isort .
uv run flake8 .
uv run mypy .

# Run tests (when available)
uv run pytest
```

### Using traditional pip
```bash
# Create virtual environment
python -m venv .venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Run the Flask service
python api_service.py

# Run with environment variables  
PORT=5000 DB_PATH=./app.db JWT_SECRET=secret python api_service.py
```

## API Endpoints

- `POST /api/users` - Create new user (expects email/password in JSON body)
- `GET /api/users/<user_id>` - Get user by ID

## Common Issues to Address

1. **api_service.py:10,16** - Global database connection with threading issues
2. **api_service.py:23,24** - KeyError when required fields missing from request
3. **api_service.py:33** - SQL injection vulnerability in INSERT query
4. **api_service.py:50** - SQL injection vulnerability in SELECT query
5. **api_service.py:56** - Assignment instead of comparison operator (SyntaxError)
6. **api_service.py:62** - Password hash exposed in API response
7. **api_service.py:67** - Debug mode enabled in production
8. **config.py:7,10** - TypeError when environment variables are None
9. **config.py:23** - Mutable default argument
10. **utils.py:8** - Weak MD5 hashing without salt
11. **utils.py:12** - Inadequate email validation
12. **utils.py:17** - Off-by-one error in retry logic
13. **utils.py:46** - Database connections never cleaned up

## Setup Requirements

- Python 3.8+ (3.12 recommended)
- uv package manager (recommended) or pip
- SQLite database file (will be created automatically)
- Environment variables:
  - `PORT` - Server port (default causes TypeError)
  - `DB_PATH` - Database file path
  - `DB_TIMEOUT` - Database connection timeout
  - `JWT_SECRET` - JWT signing secret
  - `LOG_LEVEL` - Logging level (optional, defaults to INFO)

## Project Structure

- `requirements.txt` - Production dependencies
- `pyproject.toml` - Project configuration with build system and development tools
- Modern Python tooling: black, isort, flake8, mypy, pytest

## Testing Notes

- Service runs on port from PORT env var (crashes if not set)
- Database tables need to be created manually (users table with id, email, password columns)
- Use tools like Postman or curl to test API endpoints
- No test framework configured
- Contains intentional syntax error that prevents running until fixed