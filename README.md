# 📁 SysAdmin Environment Setup Script

## 💡 Project Overview

This repository contains a robust Bash script (`setup_environment.sh`) designed to automate the initial setup of a standardized project structure. This automation is a key practice in DevOps and system administration for ensuring consistency across environments.

The script creates necessary directories, initializes key files, and applies precise permissions, saving time and reducing configuration errors.

## 🛠️ Script Functionality

The `setup_environment.sh` script performs the following tasks:

1.  **Strict Execution Control:** Implements best practices (`set -euo pipefail`) to ensure the script operates safely, failing immediately upon error or when encountering an unset variable.
2.  **Environment Creation:** Creates the core project structure, including dedicated directories for logs, configurations, and internal scripts.
3.  **Idempotence:** Uses conditional logic (`if [ -d ... ]` and `if [ -f ... ]`) to check if directories and files already exist. It will report that an item already exists rather than throwing an error or overwriting content.
4.  **Permission Control:** Sets specific, restricted permissions on key files:
    * **Logs (`logs/system.log`):** Set to `644` (read/write for owner, read-only for others).
    * **Configuration (`configs/app.conf`):** Set to `444` (read-only for all users) to prevent accidental modification.
    * **Executable Script (`scripts/backup.sh`):** Set to `755` (read/write/execute for owner, read/execute for others) to ensure the script can be run.

## 📂 Final Structure and Permissions

The script creates the following file structure and applies the corresponding permissions:

| Path | Type | Unix Permissions | Octal | Purpose |
| :--- | :--- | :--- | :--- | :--- |
| `logs/` | Directory | N/A | N/A | Stores application runtime logs. |
| `configs/` | Directory | N/A | N/A | Stores application settings and configuration files. |
| `scripts/` | Directory | N/A | N/A | Stores internal utility and maintenance scripts. |
| `logs/system.log` | File | `-rw-r--r--` | `644` | System log file. |
| `configs/app.conf` | File | `-r--r--r--` | `444` | Application configuration file. |
| `scripts/backup.sh` | File | `-rwxr-xr-x` | `755` | Executable backup script. |

## 🚀 Usage

To run the script and set up the environment in your desired location:

1.  **Navigate** to your desired project directory (e.g., `~/my_new_app`).
2.  **Save** the script content as `setup_environment.sh`.
3.  **Grant Execution Permissions:**
    ```bash
    chmod +x setup_environment.sh
    ```
4.  **Execute the Script:**
    ```bash
    ./setup_environment.sh
    ```

The script will print a detailed output showing which items were created and the final permissions applied.

***

## 📸 Proof of Execution

The following screenshots document the script's execution process and the final state of the created environment.

### 1. Script Execution and File Creation

This image shows the execution command, the initial setup process, and the successful creation of all necessary files and directories.

![Screenshot of the script starting, checking for folders and files, and successfully creating them.](./assets/Screenshot%20from%202025-12-10%2016-29-57.png)


### 2. Final Structure and Permission Verification

This image verifies the final permissions applied to the files, displays the visual directory structure (`tree`), and confirms the exact Unix permissions (`ls -l`) as required.

![Screenshot of the final output showing applied permissions, the tree structure, and detailed ls -l permissions.](./assets/Screenshot%20from%202025-12-10%2016-30-12.png)


### 3. Full Structure

This image shows the execution command of the whole process. The successful creation of all necessary files and directories. And final permissions applied to the files, displays the visual directory structure (`tree`), and confirms the exact Unix permissions (`ls -l`) as required.

![Screenshot of the final output showing applied permissions, the tree structure, and detailed ls -l permissions.](./assets/Screenshot%20from%202025-12-10%2016-29-25.png)