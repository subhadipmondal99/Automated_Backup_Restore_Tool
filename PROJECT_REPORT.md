# MINI PROJECT REPORT
## Automated Backup and Restore Tool

**Subject:** Operating Systems  
**Project Type:** Shell Scripting Mini Project  
**Platform:** Linux  
**Language:** Bash Shell Script  
**Duration:** 25 Hours

## 1. Abstract
The Automated Backup and Restore Tool is a Linux-based utility developed using Bash shell scripting. It helps protect important files such as lecture notes, examination question papers, and student records from accidental deletion or data loss. The tool copies configured directories into uniquely named, timestamped backup folders. It also provides options to list available backups, verify backup integrity using SHA-256 checksums, restore a selected backup, maintain activity logs, and remove older backups after confirmation.

## 2. Problem Statement
Faculty members may store academic documents on Linux computers. Accidental deletion, file corruption, or system failure can cause data loss. Manually copying files is inconvenient and may lead to outdated or inconsistent copies. A simple tool is therefore required to create organized backup copies and restore data when needed.

## 3. Objectives
- Automate copying of selected directories.
- Maintain multiple timestamped backup versions.
- Provide a simple menu-driven interface.
- Restore backed-up files to a chosen destination.
- Verify backup integrity using SHA-256 checksums.
- Record operations in a log file.
- Allow controlled deletion of older backups.

## 4. Hardware and Software Requirements
**Hardware:** A computer with sufficient storage for source data and backup copies.  
**Software:** Linux operating system, Bash shell, and standard Linux command-line utilities such as `cp`, `find`, `date`, and `sha256sum`.

## 5. System Design
The user configures source directories in `config/backup.conf`. The main Bash script reads this configuration and presents a menu. During backup, it creates a timestamped directory under the backup root and copies each available source directory. It then generates a SHA-256 checksum manifest. During verification, the manifest is checked. During restore, the chosen backup contents are copied into a destination directory after user confirmation. All major operations are recorded in a log.

## 6. Modules
1. **Configuration module:** Stores source paths, backup location, log path, and retention count.
2. **Backup module:** Creates a unique timestamped directory and copies selected folders.
3. **Listing module:** Displays backup names and approximate sizes.
4. **Verification module:** Checks file contents against SHA-256 hashes.
5. **Restore module:** Copies a selected backup into a destination after confirmation.
6. **Retention module:** Deletes older backups only after listing them and receiving confirmation.
7. **Logging module:** Records date, time, and operation status.

## 7. Algorithms

### Backup algorithm
1. Read configured source directories.
2. Generate a timestamp using the system date and time.
3. Create a new backup directory.
4. For each configured source directory:
   - Check whether it exists.
   - Copy it into the backup directory.
   - Record the operation in the log.
5. Generate SHA-256 checksums for backed-up files.
6. Display the backup location.

### Restore algorithm
1. Ask for a backup name and destination.
2. Validate that the backup exists.
3. Display the destination and request confirmation.
4. Copy backup contents into the destination.
5. Record the restore operation in the log.

## 8. Operating System Concepts Used
- **Shell scripting:** Automates a sequence of operating-system commands.
- **File-system operations:** Creates directories and copies files.
- **Process execution:** Bash starts utilities such as `cp`, `find`, and `sha256sum`.
- **File permissions:** Linux permissions determine which files can be read or written.
- **Time and timestamps:** The system clock gives each backup a unique name.
- **Logging:** Records operations for later inspection.
- **Data integrity:** Checksums help detect changes or corruption in backed-up files.

## 9. Testing
| Test | Action | Expected result |
|---|---|---|
| 1 | Create backup | New timestamped folder appears |
| 2 | List backups | Existing backups are displayed |
| 3 | Verify unchanged backup | Checksum verification passes |
| 4 | Restore backup | Files appear in destination |
| 5 | Modify a backed-up file | Verification reports mismatch |
| 6 | Cleanup old backups | Older copies are removed only after confirmation |

## 10. Advantages
- Easy to use through a menu.
- Maintains multiple versions of files.
- Helps recover accidentally deleted files.
- Detects file changes using checksums.
- Keeps an activity log.
- Uses standard Linux utilities and does not require a database.

## 11. Limitations and Future Scope
The current implementation stores backups locally. If the same physical disk fails, both original data and backups may be lost. Future improvements may include external-drive or remote-server storage, scheduled backups using `cron`, compression, email notifications, encryption, incremental backups, and a graphical user interface.

## 12. Conclusion
The project demonstrates how Bash shell scripting can automate an important system-administration task. It provides timestamped backups, listing, integrity verification, restoration, retention management, and logging. It is suitable as an educational demonstration of Linux file-system operations and basic data-recovery practices.

## 13. References
- GNU Bash Reference Manual: https://www.gnu.org/software/bash/manual/
- GNU Coreutils Manual: https://www.gnu.org/software/coreutils/manual/
- Linux man-pages project: https://www.kernel.org/doc/man-pages/
- `sha256sum` manual: https://www.gnu.org/software/coreutils/manual/html_node/sha2-utilities.html
