# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Module Overview

This is a TypeScript microservice debugging exercise with intentionally buggy code for learning purposes. The service implements user authentication and data processing with various production-grade issues.

## Architecture

**Core Components:**
- `api-service.ts` - Express.js REST API with user endpoints
- `config.ts` - Environment configuration and settings management  
- `utils.ts` - Helper functions for password hashing, validation, and data processing

**Dependencies:**
- Express.js for HTTP server
- PostgreSQL database (via `pg` module)
- Crypto module for password hashing
- TypeScript for compilation

## Key Bug Categories

**Security Issues:**
- SQL injection vulnerabilities in user queries
- Weak MD5 password hashing
- Poor email validation
- Database credentials exposure

**Performance Problems:**
- Memory leaks with unclosed database connections
- Blocking synchronous operations
- Inefficient deep cloning in data processing
- No connection pooling

**Error Handling:**
- Missing input validation
- Poor exception handling
- No graceful shutdown
- Race conditions with async/callback mixing

**Configuration Issues:**
- Missing environment variable validation
- No fallback values for critical settings
- Synchronous file I/O blocking event loop

## Development Commands

```bash
# Install dependencies
npm install

# Build the project
npm run build

# Run in development mode with auto-reload
npm run dev

# Run in development mode with file watching
npm run dev:watch

# Start production build
npm start

# Type checking only (no compilation)
npm run typecheck

# Clean build directory
npm run clean

# Lint TypeScript files
npm run lint
```

## API Endpoints

- `POST /api/users` - Create new user (expects email/password in JSON body)
- `GET /api/users/:id` - Get user by ID

## Common Issues to Address

1. **api-service.ts:12** - Wrong PostgreSQL module import
2. **api-service.ts:28,45** - SQL injection in user queries  
3. **api-service.ts:49** - Assignment instead of comparison operator
4. **config.ts:19,25** - Missing environment variable validation
5. **utils.ts:5** - Weak MD5 hashing algorithm
6. **utils.ts:10** - Inadequate email validation
7. **utils.ts:20** - Off-by-one error in retry logic

## Setup Requirements

- Node.js 16+ 
- PostgreSQL database running locally or remote
- Environment variables for database configuration:
  - `DB_HOST`, `DB_USER`, `DB_PASS`, `DB_NAME`, `DB_PORT`
  - `JWT_SECRET`, `PORT`, `LOG_LEVEL`

## Testing Notes

- No test framework configured
- Service runs on port 3000 by default (or PORT env var)
- Use tools like Postman or curl to test API endpoints
- Database tables need to be created manually (users table with id, email, password columns)