# MINI PROJECT REPORT

## Automated Backup and Restore Tool

**Subject:** Operating Systems  
**Project Type:** Shell Scripting Mini Project  
**Platform:** Linux (Kali Linux)  
**Programming Language:** Bash Shell Script  
**Project Duration:** 25 Hours

---

## 1. Abstract

The Automated Backup and Restore Tool is a Linux-based utility developed using Bash shell scripting. It helps protect important files such as lecture notes, examination question papers, and student records from accidental deletion or data loss.

The application copies configured directories into uniquely named, timestamped backup folders. It provides options to create and list backups, verify file integrity using SHA-256 checksums, restore backed-up data, maintain activity logs, and remove older backups through a retention policy.

The project demonstrates how Linux commands and shell scripting can be combined to automate file management and data recovery operations.

## 2. Problem Statement

Important academic documents are often stored on computers and may be lost due to accidental deletion, file modification, or system-related problems.

Manually copying files regularly can be time-consuming and may result in outdated or missing backups. Therefore, a simple automated solution is required to create organized backup copies, verify their integrity, and restore files when necessary.

## 3. Objectives

- Automate the backup of selected directories.
- Maintain multiple timestamped backup versions.
- Provide a simple menu-driven command-line interface.
- Restore backed-up contents to a specified destination.
- Verify backup integrity using SHA-256 checksums.
- Record important operations in an activity log.
- Manage old backups using a configurable retention policy.

## 4. Hardware and Software Requirements

**Hardware Requirements**

- A computer or laptop.
- Sufficient storage space for source files and backup copies.
- Keyboard and monitor.

**Software Requirements**

- Linux operating system (Kali Linux, Ubuntu, Debian, or similar).
- Bash shell.
- Standard Linux command-line utilities, including `cp`, `find`, `date`, `sha256sum`, `du`, `awk`, `sort`, and `xargs`.

## 5. System Design

The application uses a configuration file to define the source directories, backup storage location, activity log location, and retention count.

The main Bash script reads the configuration and displays an interactive menu.

During a backup operation, the application creates a uniquely named directory using the current date and time. It copies the configured source directories into that directory and generates a SHA-256 checksum manifest.

During verification, the application checks the backed-up files against the stored checksum manifest.

During restoration, the user selects a backup, specifies a destination directory, and confirms the operation. The backup contents are then copied into the destination.

Important operations are recorded in an activity log.

## 6. Project Modules

**1. Configuration Module**

Stores the source directory paths, backup location, log file location, and retention count in `config/backup.conf`.

**2. Backup Module**

Creates a timestamped backup directory and copies the configured source directories into it.

**3. Backup Listing Module**

Displays available backup folders and their approximate storage sizes.

**4. Verification Module**

Uses SHA-256 checksums to verify whether backed-up files match their recorded integrity values.

**5. Restore Module**

Copies the selected backup contents into a user-specified destination directory after confirmation.

**6. Retention Management Module**

Lists available backups and removes older backups according to the selected retention limit after user confirmation.

**7. Logging Module**

Records important operations, timestamps, and their status in the activity log.

## 7. Algorithms

### 7.1 Backup Algorithm

1. Read the configured source directories.
2. Generate a timestamp using the system date and time.
3. Create a new backup directory.
4. Check each configured source directory.
5. Copy the available directories into the backup folder.
6. Generate SHA-256 checksums for the backed-up files.
7. Save the checksum information in the backup manifest.
8. Record the operation in the activity log.
9. Display the backup completion message.

### 7.2 Restore Algorithm

1. Display the available backups.
2. Select the backup to restore.
3. Enter the destination directory.
4. Check the selected backup and destination.
5. Display the destination and request confirmation.
6. Copy the backup contents into the destination.
7. Record the restoration operation in the activity log.
8. Display the restoration completion message.

## 8. Operating System Concepts Used

**Shell Scripting:** Automates a sequence of Linux commands and operations.

**File System Operations:** Creates directories, copies files, lists files, and manages backup folders.

**Process Execution:** Bash executes external Linux utilities such as `cp`, `find`, and `sha256sum`.

**File Permissions:** Linux permissions control access to source files and destination directories.

**Time and Timestamps:** The system date and time are used to generate unique backup directory names.

**Logging:** Records application activities for future reference.

**Data Integrity:** SHA-256 checksums help detect changes or corruption in backed-up files.

## 9. Testing and Results

The following test cases are used to evaluate the application.

| Test No. | Test Operation | Expected Result |
|---|---|---|
| 1 | Create a backup | A new timestamped backup directory is created |
| 2 | List backups | Available backup directories are displayed |
| 3 | Verify an unchanged backup | All matching files show `OK` |
| 4 | Modify a source file and create another backup | A new backup containing the modified file is created |
| 5 | Modify a file inside a backup copy | Verification detects a checksum mismatch |
| 6 | Delete an original sample file and restore a backup | The backed-up file is recovered in the destination |
| 7 | View activity log | Recorded operations are displayed |
| 8 | Perform retention cleanup | Older backups are removed according to the selected limit after confirmation |

The application was tested in a Kali Linux environment using sample academic files.

## 10. Advantages

- Simple and easy-to-use menu-driven interface.
- Automated backup creation.
- Maintains multiple timestamped backup versions.
- Helps recover accidentally deleted files.
- Uses SHA-256 checksums for integrity verification.
- Maintains an activity log.
- Provides configurable backup retention.
- Uses standard Linux utilities without requiring a database.

## 11. Limitations and Future Scope

### Limitations

- Backups are stored locally by default. If the original files and backups are stored on the same physical disk, disk failure may affect both.
- The application backs up files and directories rather than creating a complete system image.
- SHA-256 verifies file integrity but does not encrypt backup contents.
- Existing files with matching names in the restoration destination may be overwritten.
- Files being modified during backup may not represent a consistent application-level snapshot.

### Future Scope

The project can be improved by introducing:

- Scheduled backups using Cron jobs.
- External drive and remote server storage.
- Backup compression.
- Encryption for sensitive backup data.
- Email notifications after backup operations.
- Incremental backup functionality.
- A graphical user interface.

## 12. Conclusion

The Automated Backup and Restore Tool demonstrates how Bash shell scripting can automate an important system administration task.

The application provides timestamped backup creation, backup listing, SHA-256 integrity verification, data restoration, retention management, and activity logging.

Through this project, practical knowledge of Linux file system operations, shell scripting, command execution, file permissions, checksums, and data recovery has been developed.

The project successfully demonstrates the use of basic Operating Systems concepts in a practical Linux environment.

## 13. References

1. **GNU Bash Reference Manual:** https://www.gnu.org/software/bash/manual/
2. **GNU Coreutils Manual:** https://www.gnu.org/software/coreutils/manual/
3. **Linux Manual Pages:** https://man7.org/linux/man-pages/
4. **GNU SHA-2 Utilities:** https://www.gnu.org/software/coreutils/manual/html_node/sha2-utilities.html

---

**Project Title:** Automated Backup and Restore Tool  
**Subject:** Operating Systems  
**Project Type:** Academic Mini Project  
**Platform:** Kali Linux  
**Language:** Bash Shell Scripting

**Developed for academic learning and practical demonstration of Linux-based backup and recovery operations.**
