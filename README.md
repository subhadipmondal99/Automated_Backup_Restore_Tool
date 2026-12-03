# Automated Backup and Restore Tool

A Linux-based backup and recovery application developed using **Bash Shell Scripting** as an Operating Systems Mini Project. The tool automates directory backups, creates timestamped backup copies, verifies file integrity using SHA-256 checksums, and restores backed-up data when required.

\<p align="center">   \<strong>Operating Systems Mini Project | Linux | Bash Shell Scripting\</strong> \</p>

## Repository

**GitHub:** [Automated Backup and Restore Tool](https://github.com/subhadipmondal99/Automated_Backup_Restore_Tool)

## 1. Project Overview

Data loss can occur due to accidental deletion, file modification, or system-related problems. Maintaining backups manually can be time-consuming and unreliable.

The Automated Backup and Restore Tool provides a simple command-line solution to protect important files and recover them when needed.

The application uses Bash scripting and standard Linux utilities to automate backup, verification, restoration, logging, and backup retention operations.

## 2. Key Features

- **Automated Backup:** Creates timestamped copies of selected directories.
- **Backup Listing:** Displays all available backup copies.
- **Integrity Verification:** Uses SHA-256 checksums to verify backup file integrity.
- **Data Restoration:** Restores selected backup contents to a specified destination.
- **Retention Management:** Removes older backups while retaining the specified number of recent backups.
- **Activity Logging:** Records important operations with timestamps.
- **Interactive Menu:** Provides a simple menu-driven interface for users.

## 3. Technologies Used

| Technology             | Purpose                        |
| ---------------------- | ------------------------------ |
| Bash Shell Scripting   | Application development        |
| Linux                  | Execution environment          |
| `cp`                   | Copying files and directories  |
| `find`                 | File and directory operations  |
| `sha256sum`            | File integrity verification    |
| `date`                 | Timestamp generation           |
| `du`                   | Backup size calculation        |
| `awk`, `sort`, `xargs` | Data processing and management |

## 4. Project Structure

```text
Automated_Backup_Restore_Tool/
│
├── config/
│   └── backup.conf
│
├── scripts/
│   └── backup_restore.sh
│
├── sample_data/
│   ├── lecture_notes/
│   ├── exam_questions/
│   └── student_records/
│
├── backups/                 # Generated backup storage
├── logs/                    # Activity logs
├── recovery_demo/            # Sample restoration output
├── Screenshort/              # Project screenshots
│
├── .gitignore
├── PROJECT_REPORT.md
└── README.md
```

## 5. System Requirements

- Linux operating system (Kali Linux, Ubuntu, Debian, Fedora, or Linux Mint).
- Bash shell.
- Standard Linux command-line utilities.
- Read permission for source directories.
- Write permission for backup and restoration destinations.

## 6. Installation and Setup

### Step 1: Clone the Repository

```bash
git clone https://github.com/subhadipmondal99/Automated_Backup_Restore_Tool.git
```

### Step 2: Navigate to the Project Directory

```bash
cd Automated_Backup_Restore_Tool
```

### Step 3: Give Execution Permission

```bash
chmod +x scripts/backup_restore.sh
```

### Step 4: Run the Application

```bash
./scripts/backup_restore.sh
```

## 7. Application Menu

The application provides the following interactive menu:

```text
==========================================
     AUTOMATED BACKUP & RESTORE TOOL
==========================================
1. Create a new backup
2. List available backups
3. Verify a backup
4. Restore a backup
5. Delete old backups (retention)
6. View activity log
0. Exit
------------------------------------------
Enter your choice:
```

### Menu Operations

| Option | Description            |
| ------ | ---------------------- |
| 1      | Create a new backup    |
| 2      | List available backups |
| 3      | Verify a backup        |
| 4      | Restore a backup       |
| 5      | Delete old backups     |
| 6      | View activity log      |
| 0      | Exit the application   |

## 8. Command-Line Usage

The application also supports direct execution through terminal commands.

**Create a backup**

```bash
./scripts/backup_restore.sh backup
```

**List available backups**

```bash
./scripts/backup_restore.sh list
```

**Verify a backup**

```bash
./scripts/backup_restore.sh verify backup_YYYYMMDD_HHMMSS
```

**Restore a backup**

```bash
./scripts/backup_restore.sh restore backup_YYYYMMDD_HHMMSS
```

The application asks the user to enter a destination directory and confirm the restoration.

**Manage backup retention**

```bash
./scripts/backup_restore.sh cleanup 5
```

This keeps the latest five backups and removes older backups after confirmation.

## 9. Configuration

The application settings are maintained in:

```text
config/backup.conf
```

The configuration file specifies the source directories, backup storage location, activity log location, and retention count.

Example configuration:

```bash
SOURCE_DIRS=(
  "$PROJECT_DIR/sample_data/lecture_notes"
  "$PROJECT_DIR/sample_data/exam_questions"
  "$PROJECT_DIR/sample_data/student_records"
)

BACKUP_ROOT="$PROJECT_DIR/backups"
LOG_FILE="$PROJECT_DIR/logs/backup_restore.log"

RETENTION_COUNT=10
```

Users can modify the source directory paths according to their requirements.

## 10. Working Procedure

The application follows these steps:

1. The user launches the Bash application.
2. The application loads the backup configuration.
3. The user selects the backup operation.
4. The configured directories are copied into a timestamped backup folder.
5. SHA-256 checksums are generated for integrity verification.
6. The user can list and verify available backups.
7. If original files are deleted or lost, the user can restore their contents into a destination directory.
8. Operations are recorded in the activity log.
9. The retention feature manages older backup copies.

### Generated Backup Structure

```text
backups/
│
└── backup_YYYYMMDD_HHMMSS/
    ├── 1_lecture_notes/
    ├── 2_exam_questions/
    ├── 3_student_records/
    └── SHA256SUMS
```

**Restoration Note:** The current implementation copies the numbered backup directories into the destination directory. It does not automatically recreate the original source directory hierarchy.

## 11. Testing and Demonstration

The following operations are used to test the project:

| Test              | Expected Result                                           |
| ----------------- | --------------------------------------------------------- |
| Create Backup     | Timestamped backup folder is generated                    |
| List Backups      | Available backups are displayed                           |
| Verify Backup     | Files with matching checksums show `OK`                   |
| Modify File       | Modified content can be included in a new backup          |
| Delete File       | Original file is removed                                  |
| Restore Backup    | Previously backed-up file can be recovered                |
| Activity Log      | Recorded operations are displayed                         |
| Retention Cleanup | Older backups are removed according to the selected limit |

## 12. Limitations

- Backups are stored locally by default. If the original files and backups are on the same physical disk, disk failure may affect both.
- The application backs up files and directories; it does not create a complete system image.
- SHA-256 verifies file integrity but does not encrypt backup contents.
- Existing files with matching names in the restoration destination may be overwritten.
- Files modified during an ongoing backup may not represent a consistent application-level snapshot.

For better data protection, important backups should also be stored on a separate physical drive or remote storage.

## 13. Learning Outcomes

This project provides practical experience with:

- Linux file system and directory management.
- Bash shell scripting.
- Command-line interface development.
- File backup and recovery operations.
- Timestamp-based file management.
- SHA-256 checksum verification.
- Activity logging and error handling.
- Backup retention management.

## 14. Academic Information

**Project:** Automated Backup and Restore Tool

**Subject:** Operating Systems

**Project Type:** Academic Mini Project

**Development Environment:** Kali Linux

**Programming Language:** Bash Shell Scripting

This project demonstrates the practical application of Operating Systems concepts through Linux shell scripting and automation.

## 15. Author and Repository

**GitHub Repository:**
[https://github.com/subhadipmondal99/Automated_Backup_Restore_Tool](https://github.com/subhadipmondal99/Automated_Backup_Restore_Tool)

**Repository Clone URL:**

```bash
git clone https://github.com/subhadipmondal99/Automated_Backup_Restore_Tool.git
```

---

*Developed for academic learning and practical demonstration of Linux-based backup and recovery operations.*
