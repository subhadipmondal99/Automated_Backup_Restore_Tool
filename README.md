# Automated Backup and Restore Tool

**Course:** Operating Systems Mini Project  
**Technology:** Bash Shell Scripting on Linux  
**Purpose:** Back up selected directories into timestamped folders, verify copies, and restore them when needed.

## 1. Requirements
- Linux (Ubuntu, Debian, Fedora, Linux Mint, or WSL2 with a Linux distribution)
- Bash
- Standard utilities: `cp`, `find`, `date`, `sha256sum`, `awk`, `du`, `sort`, `xargs`
- A user account with read permission on source folders and write permission on backup/destination folders

## 2. Project structure

```text
Automated_Backup_Restore_Tool/
├── config/
│   └── backup.conf
├── scripts/
│   └── backup_restore.sh
├── sample_data/
│   ├── lecture_notes/
│   ├── exam_questions/
│   └── student_records/
├── backups/
├── logs/
└── PROJECT_REPORT.md
```

## 3. Run it

Open a terminal in the project directory:

```bash
chmod +x scripts/backup_restore.sh
./scripts/backup_restore.sh
```

Choose **1** to create a backup. A folder such as `backup_20261202_113000` is created under `backups/`.

## 4. Commands

```bash
./scripts/backup_restore.sh backup
./scripts/backup_restore.sh list
./scripts/backup_restore.sh verify backup_YYYYMMDD_HHMMSS
./scripts/backup_restore.sh restore backup_YYYYMMDD_HHMMSS /path/to/restore
./scripts/backup_restore.sh cleanup 5
./scripts/backup_restore.sh help
```

The restore command asks for confirmation before copying. If destination files have the same names, they may be overwritten. For a safe demonstration, restore into a new empty directory.

## 5. Configure source folders

Edit `config/backup.conf`. Add absolute paths to the `SOURCE_DIRS` array:

```bash
SOURCE_DIRS=(
  "/home/your-user/Documents/Lectures"
  "/home/your-user/Documents/QuestionPapers"
)
```

Do not back up the project's own `backups` directory as a source. Avoid using real confidential student records in a classroom demonstration; use dummy data.

## 6. Test procedure

1. Run the script and create a backup.
2. List backups and note the timestamped folder name.
3. Verify that backup; all checksum entries should say `OK`.
4. Create a temporary restore destination.
5. Restore the backup into that destination.
6. Compare the restored files with the sample files.
7. Change a file inside a backup copy and run verification again; it should report a checksum failure.
8. Create multiple backups and test cleanup with a small retention number. Read the list carefully before confirming deletion.

## 7. Important limitations
- This is a local backup demonstration. A backup stored on the same physical disk may also be lost if that disk fails. For real protection, store backups on a separate drive or remote server.
- The script copies files; it does not create a bootable system image.
- A running application may modify files while they are being copied. For critical live databases, use the database's own consistent export/backup procedure.
- File permissions may require appropriate access rights.
- The cleanup feature permanently removes older backup folders after an explicit `DELETE` confirmation. Keep a separate copy of important data.

## 8. Academic note
This project demonstrates shell scripting, directory/file operations, process execution, command-line interfaces, timestamps, logging, checksums, and recovery. Review the code and be prepared to explain each function during the viva.
