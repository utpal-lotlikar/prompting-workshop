#!/bin/bash

# Bug 1: No error handling setup
# Bug 2: No logging configuration

DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/backups"
DB_NAME="production_db"
DB_USER="backup_user"
DB_PASS="backup_pass"  # Bug 3: Hardcoded password

# Bug 4: No validation if backup directory exists
mkdir $BACKUP_DIR/$DATE

# Bug 5: No space check before backup
echo "Starting backup at $(date)"

# Bug 6: No error handling for database dump
mysqldump -u $DB_USER -p$DB_PASS $DB_NAME > $BACKUP_DIR/$DATE/database.sql

# Bug 7: No validation that dump succeeded
if [ $? -eq 0 ]; then
    echo "Database backup completed"
else
    echo "Database backup failed"
    # Bug 8: Script continues even after failure
fi

# Bug 9: No file integrity checks
echo "Compressing database backup..."
gzip $BACKUP_DIR/$DATE/database.sql

# Bug 10: No error handling for file operations
echo "Backing up application files..."
tar -czf $BACKUP_DIR/$DATE/app_files.tar.gz /var/www/

# Bug 11: No verification of tar operation
# Bug 12: No file size validation

# Bug 13: Unsafe rsync without proper error handling
echo "Syncing to remote backup server..."
rsync -av $BACKUP_DIR/$DATE/ backup@backup-server:/remote/backups/$DATE/

# Bug 14: No verification of rsync completion
# Bug 15: No cleanup of local backups after remote sync

# Bug 16: No retention policy - will fill up disk
echo "Backup completed at $(date)"

# Bug 17: No notification system
# Bug 18: No backup verification/restore test

# Cleanup function with bugs
cleanup_old_backups() {
    # Bug 19: Dangerous rm command without proper validation
    find $BACKUP_DIR -type d -mtime +7 -exec rm -rf {} \;
    
    # Bug 20: No confirmation that cleanup succeeded
    # Bug 21: Could delete wrong directories if path variables are wrong
}

# Bug 22: No validation before calling cleanup
cleanup_old_backups