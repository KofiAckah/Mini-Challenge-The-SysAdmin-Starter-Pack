#!/bin/bash

# Enable strict error checking for production-ready scripts
set -euo pipefail
IFS=$'\n\t'

#--- Mini-Challenge: The SysAdmin Starter Pack: By Joel Livingstone Kofi Ackah ---

# Define Color Codes
GREEN='\e[32m'
RED='\e[31m'
BLUE='\e[34m'
YELLOW='\e[33m' # Added YELLOW for Warning/Existing
BOLD='\e[1m'
NC='\e[0m'

# --- LOGGING FUNCTION ---
# Usage: log_message <LEVEL> <MESSAGE>
# Levels: INFO, SUCCESS, WARN, ERROR, HEADER
log_message() {
    local LEVEL="$1"
    local MESSAGE="$2"
    local COLOR="$NC"

    case "$LEVEL" in
        INFO)
            COLOR="$BLUE"
            ;;
        SUCCESS)
            COLOR="$GREEN"
            ;;
        WARN)
            COLOR="$YELLOW" # Used for Existing items
            ;;
        ERROR)
            COLOR="$RED"
            ;;
        HEADER)
            COLOR="${BOLD}${BLUE}"
            ;;
        *) # Default case for unhandled levels
            COLOR="$NC"
            ;;
    esac

    # Output Format: [TIMESTAMP] [LEVEL] MESSAGE
    # Use 'date' command for a standardized timestamp
    echo -e "${COLOR}[$(date +'%Y-%m-%d %H:%M:%S')] [${LEVEL}] ${MESSAGE}${NC}"
}


# --- CONFIGURATION ---
DIR_LOGS="logs"
DIR_CONFIGS="configs"
DIR_SCRIPTS="scripts"

FILE_SYSLOG="system.log"
FILE_APP_CONF="app.conf"
FILE_BACKUP_SH="backup.sh"


# --- MAIN EXECUTION ---
log_message HEADER "Starting Environment Setup Script..."
echo # Add space after header

# --- Helper Function to Create Items (Implements Idempotence and Logging) ---
# $1: item_path, $2: item_type (dir or file)
create_item() {
    local path="$1"
    local type="$2"

    if [[ "$type" == "dir" ]]; then
        if [ -d "$path" ]; then
            log_message WARN "Directory already exists: $path"
        else
            mkdir "$path"
            log_message SUCCESS "Directory created successfully: $path"
        fi
    
    elif [[ "$type" == "file" ]]; then
        if [ -f "$path" ]; then
            log_message WARN "File already exists: $path"
        else
            touch "$path"
            log_message SUCCESS "File created successfully: $path"
        fi
    fi
}

# Directory Creation
log_message HEADER "Checking for Folders: $DIR_LOGS, $DIR_CONFIGS, $DIR_SCRIPTS"

create_item "$DIR_LOGS" "dir"
create_item "$DIR_CONFIGS" "dir"
create_item "$DIR_SCRIPTS" "dir"
echo # Add space

# File Creation
log_message HEADER "Checking for Files: $FILE_SYSLOG, $FILE_APP_CONF, $FILE_BACKUP_SH"

create_item "$DIR_LOGS/$FILE_SYSLOG" "file"
create_item "$DIR_CONFIGS/$FILE_APP_CONF" "file"
create_item "$DIR_SCRIPTS/$FILE_BACKUP_SH" "file"
echo # Add space

log_message INFO "Adding sample content to created files."

# Add a sample content
echo "Sample log content" > logs/system.log
echo "app_name=DevOpsApp" > configs/app.conf
echo '#!/bin/bash' > scripts/backup.sh
echo 'echo "Backup script running..."' >> scripts/backup.sh
log_message SUCCESS "Content added to all files."
echo # Add space

# Changing Permissions on files
log_message HEADER "Applying Permissions to Files"

# Permissions based on expected output (rw-r--r--) to system.log 
chmod 644 $DIR_LOGS/$FILE_SYSLOG
log_message INFO "Applied 644 (rw-r--r--) to $DIR_LOGS/$FILE_SYSLOG"

# Permissions based on expected output (r--r--r--) to app.conf
chmod 444 $DIR_CONFIGS/$FILE_APP_CONF
log_message INFO "Applied 444 (r--r--r--) to $DIR_CONFIGS/$FILE_APP_CONF"

# Permissions based on expected output (rwxr-xr-x) to backup.sh
chmod 755 $DIR_SCRIPTS/$FILE_BACKUP_SH
log_message INFO "Applied 755 (rwxr-xr-x) to $DIR_SCRIPTS/$FILE_BACKUP_SH"
echo # Add space

# Final Output Display
log_message HEADER "Final Environment State Verification"

echo -e "\n${BOLD}Directory Structure (tree):${NC}"
# Use 'tree' for professional output, fall back to simple 'ls' if not installed
if command -v tree &> /dev/null; then
    tree .
else
    log_message WARN "'tree' command not found. Falling back to ls -F output."
    ls -F
fi

# Display the final permissions
echo -e "\n${BOLD}Detailed Permissions (ls -l):${NC}"
ls -lR logs configs scripts

log_message SUCCESS "Script execution successfully completed!"