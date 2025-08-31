# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Module Overview

This is a DevOps automation scripts debugging exercise with intentionally buggy bash scripts for learning purposes. The scripts handle critical production operations including deployment, backup, and system monitoring.

## Architecture

**Core Scripts:**
- `deploy.sh` - Application deployment automation with git operations and service management
- `backup.sh` - Database and file backup system with remote synchronization
- `monitor.sh` - System monitoring with CPU, memory, disk, and service checks

**Dependencies:**
- Standard Unix/Linux utilities: git, npm, systemctl, mysqldump, rsync, tar, gzip
- System monitoring tools: top, free, df, mail
- File system operations and process management

## Key Bug Categories

**Error Handling:**
- Missing `set -e`, `set -u`, `set -o pipefail` for proper error handling
- No validation of command success/failure
- Scripts continue execution after critical failures
- Poor exception handling and recovery

**Security Issues:**
- Hardcoded passwords and credentials
- Unsafe file operations and path handling
- No input validation or sanitization
- Debug mode configurations

**Resource Management:**
- No space checks before operations
- Memory leaks with uncleaned temporary files
- Dangerous cleanup commands without validation
- No retention policies leading to disk exhaustion

**Reliability Problems:**
- Race conditions in deployment process
- No atomic operations (can leave system in broken state)
- Missing dependency and tool availability checks
- No rollback mechanisms

**Configuration Issues:**
- Hardcoded paths and thresholds without flexibility
- No environment-specific configurations
- Missing logging and monitoring setup
- No command-line argument handling

## Development Commands

```bash
# Make scripts executable
chmod +x *.sh

# Run deployment script
./deploy.sh <app-name> <environment> <version>

# Example deployment
./deploy.sh myapp production v1.2.3

# Run backup script
./backup.sh

# Run monitoring script (runs continuously)
./monitor.sh

# Check script syntax
bash -n deploy.sh
bash -n backup.sh  
bash -n monitor.sh

# Run with debugging
bash -x deploy.sh myapp staging v1.0.0
```

## Script Usage

### deploy.sh
- **Purpose**: Automated application deployment with git checkout, build, and service restart
- **Arguments**: `<app-name> <environment> <version>`
- **Operations**: Git fetch/checkout, npm install/build, service management, file copying

### backup.sh  
- **Purpose**: Database and application file backup with remote synchronization
- **Arguments**: None (uses hardcoded configuration)
- **Operations**: MySQL dump, file compression, rsync to remote server, cleanup

### monitor.sh
- **Purpose**: Continuous system monitoring with alerting
- **Arguments**: None (runs in infinite loop)
- **Operations**: CPU/memory/disk checks, service monitoring, email alerts

## Common Issues to Address

### deploy.sh
1. **Lines 3-5** - Missing error handling setup (`set -e`, `set -u`, `set -o pipefail`)
2. **Lines 8-10** - No input validation for required arguments
3. **Lines 23,26-28** - No error handling for git operations
4. **Lines 40-41** - Non-atomic deployment can leave system broken
5. **Lines 47** - Race condition starting service before files copied
6. **Line 59** - Hardcoded password in database migration

### backup.sh
1. **Lines 10** - Hardcoded password security issue
2. **Lines 13,19** - No validation of backup directory and database dump
3. **Lines 42** - Unsafe rsync without error handling
4. **Line 56** - Dangerous rm command without validation
5. **Lines 22-27** - Script continues after backup failure

### monitor.sh
1. **Lines 14,26,37** - Unreliable parsing of system command output
2. **Lines 17,29,40** - No validation that values are numbers
3. **Lines 52** - systemctl may not be available on all systems
4. **Lines 65** - No validation of email configuration
5. **Lines 75-88** - No graceful shutdown or PID management

## Setup Requirements

- Linux/Unix system with standard utilities
- MySQL client tools for database operations
- Node.js and npm for application builds
- systemctl for service management (systemd systems)
- rsync and SSH access to backup server
- Mail configuration for monitoring alerts
- Write permissions to application and backup directories

## Testing Notes

- Scripts contain intentional bugs and should not be run in production
- Requires specific directory structures and services to be present
- Database and service names are hardcoded and may not exist
- Remote backup server configuration needed for backup.sh
- Monitor script runs indefinitely - use Ctrl+C to stop
- Some operations require root privileges (systemctl, directory access)