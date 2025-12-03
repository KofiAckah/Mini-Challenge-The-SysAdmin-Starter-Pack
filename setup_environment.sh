#! /bin/bash

#---Mini-Challenge: The SysAdmin Starter Pack: By Joel Livingstone Kofi Ackah---

echo "######################################################"
echo "################## Starting Script ###################"
echo "######################################################"

###
#--Declare Folder names
DIR_Logs="logs"
DIR_Configs="configs"
DIR_Scripts="scripts"

###
#--Declare File names
FILE_syslog="system.log"
FILE_app_conf="app.conf"
FILE_backupSH="backup.sh"


#-Folder Works Here-#
###
#---Check if Folder's exists
echo "--- Checking for Folders: $DIR_Logs , $DIR_Configs, $DIR_Scripts ---"
echo # Just to give space for execution

if [ -d "$DIR_Logs" ] && [ -d "$DIR_Configs" ] && [ -d "$DIR_Scripts" ]; then
# If all folders exists, execute this block
  echo "All folders already exists" 
  echo "Skipping Creation..."
else
  echo "Either one of the folder is not created"
  echo "Starting creation soon"
  Start_Folder_Creation=true
fi

# Start to create folder's
if [ "$Start_Folder_Creation" = true ]; then
  
  echo # Just to give space for execution
  echo "--- checking if $DIR_Logs exist"
  if [ -d $DIR_Logs ]; then
    echo "$DIR_Logs already exitst"
  else
    echo "--- Creating Folder For $DIR_Logs"
    mkdir $DIR_Logs
    echo "--- Folder $DIR_Logs created successfully"
  fi

  echo # Just to give space for execution
  echo "--- checking if $DIR_Configs exist"
  if [ -d $DIR_Configs ]; then
    echo "$DIR_Configs already exitst"
  else
    echo "--- Creating Folder For $DIR_Configs"
    mkdir $DIR_Configs
    echo "--- Folder $DIR_Configs created successfully"
  fi

  echo # Just to give space for execution
  echo "--- checking if $DIR_Scripts exist"
  if [ -d $DIR_Scripts ]; then
    echo "$DIR_Scripts already exitst"
  else
    echo "--- Creating Folder For $DIR_Scripts"
    mkdir $DIR_Scripts
    echo "--- Folder $DIR_Scripts created successfully"
  fi
fi


#-File Works Here-#
###
#---Check if File's exists
echo "--- Checking for Folders: $FILE_syslog , $FILE_app_conf, $FILE_backupSH ---"
echo # Just to give space for execution

if [ -f "$DIR_Logs/$FILE_syslog" ] && [ -f "$DIR_Configs/$FILE_app_conf" ] && [ -f "$DIR_Scripts/$FILE_backupSH" ]; then
  echo "All three files exist"
  echo "Skiping Creation"
  echo 
else
  echo "Either one of the file is not created"
  echo "Starting creation soon"
  Start_File_Creation=true
fi

# Start to create files's
if [ "$Start_File_Creation" = true ]; then

  echo # Just to give space for execution
  echo "--- checking if $FILE_syslog exist"
  if [ -f "$DIR_Logs/$FILE_syslog" ]; then
    echo "$FILE_syslog already exitst"
  else
    echo "--- Creating Folder For $FILE_syslog"
    touch $DIR_Logs/$FILE_syslog
    echo "--- File $FILE_syslog created successfully"
  fi

  echo # Just to give space for execution
  echo "--- checking if $FILE_app_conf exist"
  if [ -f "$DIR_Configs/$FILE_app_conf" ]; then
    echo "$FILE_app_conf already exitst"
  else
    echo "--- Creating Folder For $FILE_app_conf"
    touch $DIR_Configs/$FILE_app_conf
    echo "--- File $FILE_app_conf created successfully"
  fi

  echo # Just to give space for execution
  echo "--- checking if $FILE_backupSH exist"
  if [ -f "$DIR_Scripts/$FILE_backupSH" ]; then
    echo "$FILE_backupSH already exitst"
  else
    echo "--- Creating Folder For $FILE_backupSH"
    touch $DIR_Scripts/$FILE_backupSH
    echo "--- File $FILE_backupSH created successfully"
  fi
fi

echo
echo "######################################################"
echo "########## Done creating Files and Folders ###########"
echo "######################################################"


#Changing Permissions on files
echo
echo "--- Start changing permissions on all three files"
echo

echo "Changing permissions on $FILE_syslog"
chmod 644 $DIR_Logs/$FILE_syslog
echo "--Permission changed"
echo "Checking permissions on $FILE_syslog"
echo "---------------------------------------"
ls -al $DIR_Logs/$FILE_syslog

echo "Changing permissions on $FILE_app_conf"
chmod 644 $DIR_Configs/$FILE_app_conf
echo "--Permission changed"
echo "Checking permissions on $FILE_app_conf"
echo "---------------------------------------"
ls -al $DIR_Configs/$FILE_app_conf

echo "Changing permissions on $FILE_backupSH"
chmod 644 $DIR_Scripts/$FILE_backupSH
echo "--Permission changed"
echo "Checking permissions on $FILE_backupSH"
echo "---------------------------------------"
ls -al $DIR_Scripts/$FILE_backupSH

echo 
echo "######################################################"
echo "############# Script execution complete ##############"
echo "######################################################"