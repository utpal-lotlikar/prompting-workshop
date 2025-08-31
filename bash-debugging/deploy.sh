#!/bin/bash

# Bug 1: Missing set -e for error handling
# Bug 2: No set -u for undefined variables  
# Bug 3: No set -o pipefail for pipe failures

# Bug 4: No input validation
APP_NAME=$1
ENVIRONMENT=$2
VERSION=$3

# Bug 5: No default values or validation
echo "Deploying $APP_NAME version $VERSION to $ENVIRONMENT"

# Bug 6: No logging setup
LOG_FILE="/var/log/deploy.log"

# Bug 7: Hardcoded paths without validation
APP_DIR="/opt/applications/$APP_NAME"
BACKUP_DIR="/tmp/backup"

# Bug 8: No validation if directories exist
cd $APP_DIR

# Bug 9: No error handling for git operations
git fetch origin
git checkout $VERSION
git pull origin $VERSION

# Bug 10: No validation of dependencies
echo "Installing dependencies..."
npm install

# Bug 11: No health check before proceeding
echo "Building application..."
npm run build

# Bug 12: No atomic deployment (can leave system in broken state)
echo "Stopping application..."
systemctl stop $APP_NAME

# Bug 13: No backup before deployment
echo "Deploying new version..."
cp -r ./dist/* /var/www/$APP_NAME/

# Bug 14: Race condition - starting before files are fully copied
systemctl start $APP_NAME

# Bug 15: No post-deployment verification
echo "Deployment complete!"

# Bug 16: No cleanup of old versions
# Bug 17: No rollback mechanism
# Bug 18: No notification on success/failure

# Function with bugs
deploy_database_migrations() {
    # Bug 19: No password handling security
    mysql -u root -p$DB_PASSWORD -e "USE $DB_NAME; SOURCE migrations.sql;"
    
    # Bug 20: No migration versioning or rollback
    # Bug 21: No validation that migration succeeded
}

# Bug 22: Function called without proper error checking
deploy_database_migrations

# Bug 23: No exit status handling