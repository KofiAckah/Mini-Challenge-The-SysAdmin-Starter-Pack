#!/bin/bash

# Enable strict error checking for production-ready scripts
set -euo pipefail
IFS=$'\n\t'

#---Mini-Challenge: The SysAdmin Starter Pack: By Joel Livingstone Kofi Ackah---

# Declare Color Codes
GREEN='\e[32m'
RED='\e[31m'
BLUE='\e[34m'
BOLD='\e[1m'
NC='\e[0m'

#--Declare Folder names
DIR_LOGS="logs"
DIR_CONFIGS="configs"
DIR_SCRIPTS="scripts"

#--Declare File names
FILE_SYSLOG="system.log"
FILE_APP_CONF="app.conf"
FILE_BACKUP_SH="backup.sh"


# ----------------- MAIN EXECUTION -----------------
echo -e "${BOLD}${BLUE}Starting Environment Setup Script...${NC}\n"


#---Check if Folder's exists
echo -e "${BOLD}--- Checking for Folders: $DIR_LOGS , $DIR_CONFIGS, $DIR_SCRIPTS ---${NC}\n"


# Checking or Creating the Log Folder exist
echo -e "${BOLD}--- checking if $DIR_LOGS exist ${NC}\n"
if [ -d $DIR_LOGS ]; then
  echo -e "${RED} $DIR_LOGS already exitst ${NC}\n"
else
  mkdir $DIR_LOGS
  echo -e "${GREEN}--- Folder $DIR_LOGS created successfully ${NC}\n"
fi


# Checking or Creating the Config Folder exist
echo -e "${BOLD}--- checking if $DIR_CONFIGS exist ${NC}\n"
if [ -d $DIR_CONFIGS ]; then
  echo -e "${RED} $DIR_CONFIGS already exitst ${NC}\n"
else
  mkdir $DIR_CONFIGS
  echo -e "${GREEN}--- Folder $DIR_CONFIGS created successfully ${NC}\n"
fi


# Checking or Creating the Script Folder exist
echo -e "${BOLD}--- checking if $DIR_SCRIPTS exist ${NC}\n"
if [ -d $DIR_SCRIPTS ]; then
  echo -e "${RED}$DIR_SCRIPTS already exitst ${NC}\n"
else
  mkdir $DIR_SCRIPTS
  echo -e "${GREEN}--- Folder $DIR_SCRIPTS created successfully ${NC}\n"
fi




#---Check if File's exists
echo -e "${BOLD}--- Checking for Folders: $FILE_SYSLOG , $FILE_APP_CONF, $FILE_BACKUP_SH ---${NC}\n"


# Check if system.log file exist
echo -e "${BOLD}--- checking if $FILE_SYSLOG exist ${NC}\n"
if [ -f "$DIR_LOGS/$FILE_SYSLOG" ]; then
  echo -e "${RED} $FILE_SYSLOG already exitst ${NC}\n"
else
  touch $DIR_LOGS/$FILE_SYSLOG
  echo -e "${RED}--- File $FILE_SYSLOG created successfully ${NC}\n"
fi


# Check if app.conf file exist
echo "${BOLD}--- checking if $FILE_APP_CONF exist ${NC}\n"
if [ -f "$DIR_CONFIGS/$FILE_APP_CONF" ]; then
  echo "${RED} $FILE_APP_CONF already exitst ${NC}\n"
else
  touch $DIR_CONFIGS/$FILE_APP_CONF
  echo "${GREEN}--- File $FILE_APP_CONF created successfully ${NC}\n"
fi


# Check if backup.sh file exist
echo "${BOLD}--- checking if $FILE_BACKUP_SH exist ${NC}\n"
if [ -f "$DIR_SCRIPTS/$FILE_BACKUP_SH" ]; then
  echo "${RED} $FILE_BACKUP_SH already exitst ${NC}\n"
else
  touch $DIR_SCRIPTS/$FILE_BACKUP_SH
  echo "${GREEN}--- File $FILE_BACKUP_SH created successfully ${NC}\n"
fi

echo -e "${GREEN}Done creating Files and Folders ${NC}\n"


#Add a sample content as per task 3
echo "Sample log content" > logs/system.log
echo "app_name=DevOpsApp" > configs/app.conf
echo '#!/bin/bash' > scripts/backup.sh
echo 'echo "Backup script running..."' >> scripts/backup.sh
echo -e "${GREEN}Content added to all files.${NC}\n"


#Changing Permissions on files
echo -e "${BOLD}--- Applying Permissions ---${NC}\n"

# Permissions based on expected output (rw-r--r--) to system.log 
chmod 644 $DIR_LOGS/$FILE_SYSLOG
echo -e "Applied ${BLUE}644 (rw-r--r--)${NC} to logs/system.log"

# Permissions based on expected output (r--r--r--) to app.conf
chmod 444 $DIR_CONFIGS/$FILE_APP_CONF
echo -e "Applied ${BLUE}444 (r--r--r--)${NC} to configs/app.conf"

# Permissions based on expected output (rwxr-xr-x) to backup.sh
chmod 755 $DIR_SCRIPTS/$FILE_BACKUP_SH
echo -e "Applied ${BLUE}755 (rwxr-xr-x)${NC} to scripts/backup.sh \n"


echo -e "\n${BOLD}Directory Structure (tree):${NC}"
# Use 'tree' for professional output, fall back to simple 'ls' if not installed
if command -v tree &> /dev/null; then
    tree .
else
    echo "Warning: 'tree' command not found. Install it for better output (e.g., sudo apt install tree)."
    ls -F
fi

# Display the final permissions (Task 5)
echo -e "\n${BOLD}Detailed Permissions (ls -l):${NC}"
ls -l logs configs scripts

echo -e "\n${BOLD}${GREEN}Script execution successfully completed!${NC}"