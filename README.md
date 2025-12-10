# 📁 SysAdmin Starter Pack: Automated Environment Setup

## 📝 Project Summary

This project implements a Bash script, `setup_environment.sh`, designed to automate common Linux administrative tasks for a new project environment. It follows a DevOps best practice of creating a predictable and standardized folder structure, ensuring correct file permissions, and gracefully handling existing components.

[cite_start]This script successfully completes the requirements of the Mini-Challenge: The SysAdmin Starter Pack[cite: 1].

## 🎯 Challenge Goal

[cite_start]To create and run a Bash script that automates common Linux administrative tasks, including file management, directory organization, and permission settings[cite: 3].

The script achieves the required folder structure and sets specific permissions for logs, configurations, and executable scripts.

## ⚙️ Execution and Logic

[cite_start]The script adheres to strict execution standards and implements conditional logic as required by the **Challenge Extension**[cite: 24, 25].

### Key Features Implemented:

1.  **Strict Error Handling:** Uses `set -euo pipefail` for immediate exit on error, undefined variables, or pipeline failure.
2.  [cite_start]**Conditional Creation:** Implements `if/then/else` logic to check for the existence of directories and files (`-d` and `-f`) before attempting creation, and prints the required message: "Directory already exists: [directory_name]"[cite: 26].
3.  [cite_start]**Required Structure:** Creates the following directories and files[cite: 19, 20]:
    * `logs/` (with `system.log`)
    * `configs/` (with `app.conf`)
    * `scripts/` (with `backup.sh`)
4.  [cite_start]**Permission Settings:** Applies the required permissions using `chmod`[cite: 6]:
    * [cite_start]`logs/system.log`: **`644`** (`-rw-r--r--`) [cite: 36]
    * [cite_start]`configs/app.conf`: **`444`** (`-r--r--r--`) [cite: 36]
    * [cite_start]`scripts/backup.sh`: **`755`** (`-rwxr-xr-x`) [cite: 36]
5.  [cite_start]**Professional Output:** Provides a clear and professional final display of the environment using the `tree` command and `ls -l`[cite: 23, 38].

## 🖼️ Screenshot Guide for Submission

[cite_start]The submission requires documented screenshots of the entire screen, with the date and time visible[cite: 41], demonstrating the successful execution of the script and the final environment state.

### Recommended Screenshot Area:

Capture the **full terminal output** from the execution command (`./setup_environment.sh`) down to the final line: **`Script execution successfully completed!`**

This single screenshot should verify:
* **Graceful Handling:** Showing the creation process (or the "already exists" message).
* [cite_start]**Permission Proof:** Displaying the applied permissions under the "Detailed Permissions" section[cite: 36].
* [cite_start]**Structure Proof:** Displaying the final directory structure under the "Directory Structure (tree)" section[cite: 28, 29].

## 🏃 How to Run the Script

1.  **Setup:** Create the working directory:
    ```bash
    mkdir ~/devops_challenge && cd ~/devops_challenge
    ```
2.  **Save:** Save the script content as `setup_environment.sh` in that directory.
3.  **Permission:** Make the script executable:
    ```bash
    chmod +x setup_environment.sh
    ```
4.  **Execute:** Run the script:
    ```bash
    ./setup_environment.sh
    ```