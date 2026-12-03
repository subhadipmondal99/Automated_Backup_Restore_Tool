#!/usr/bin/env bash
# Automated Backup and Restore Tool
# OS Mini Project - Bash/Linux
set -Eeuo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
CONFIG_FILE="${CONFIG_FILE:-$PROJECT_DIR/config/backup.conf}"

if [[ ! -f "$CONFIG_FILE" ]]; then
  echo "ERROR: Configuration file not found: $CONFIG_FILE" >&2
  exit 1
fi
# shellcheck source=/dev/null
source "$CONFIG_FILE"

: "${BACKUP_ROOT:=$PROJECT_DIR/backups}"
: "${LOG_FILE:=$PROJECT_DIR/logs/backup_restore.log}"
: "${RETENTION_COUNT:=10}"
mkdir -p "$BACKUP_ROOT" "$(dirname "$LOG_FILE")"

log() {
  local message="$1"
  printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$message" | tee -a "$LOG_FILE"
}

die() { log "ERROR: $1"; exit 1; }

check_dependencies() {
  local cmd
  for cmd in cp find date sha256sum awk; do
    command -v "$cmd" >/dev/null 2>&1 || die "Required command '$cmd' is not installed."
  done
}

valid_backup_name() {
  [[ "$1" =~ ^backup_[0-9]{8}_[0-9]{6}$ ]] && [[ -d "$BACKUP_ROOT/$1" ]]
}

create_backup() {
  check_dependencies
  if [[ ${#SOURCE_DIRS[@]} -eq 0 ]]; then die "No SOURCE_DIRS configured."; fi

  local stamp backup_dir source name index=0
  stamp="$(date '+%Y%m%d_%H%M%S')"
  backup_dir="$BACKUP_ROOT/backup_$stamp"
  while [[ -e "$backup_dir" ]]; do
    sleep 1
    stamp="$(date '+%Y%m%d_%H%M%S')"
    backup_dir="$BACKUP_ROOT/backup_$stamp"
  done
  mkdir -p "$backup_dir"

  log "Starting backup: $(basename "$backup_dir")"
  for source in "${SOURCE_DIRS[@]}"; do
    [[ -d "$source" ]] || { log "WARNING: Skipping missing directory: $source"; continue; }
    name="$(basename "${source%/}")"
    # Prefix each copy to avoid collisions when two sources share a basename.
    index=$((index + 1))
    if ! cp -a -- "$source" "$backup_dir/${index}_${name}"; then
      rm -rf -- "$backup_dir"
      die "Copy failed for $source. Incomplete backup removed."
    fi
    log "Backed up: $source"
  done

  if [[ -z "$(find "$backup_dir" -mindepth 1 -print -quit)" ]]; then
    rmdir "$backup_dir"
    die "No configured source directory was available; no backup created."
  fi

  (
    cd "$backup_dir"
    find . -type f ! -name 'SHA256SUMS' -print0 |
      sort -z |
      xargs -0 -r sha256sum > SHA256SUMS
  )
  log "Backup completed: $backup_dir"
  echo "Backup created successfully: $backup_dir"
}

list_backups() {
  echo "Available backups:"
  local found=0 dir
  while IFS= read -r dir; do
    [[ -n "$dir" ]] || continue
    found=1
    printf '  %-24s %s\n' "$(basename "$dir")" "$(du -sh "$dir" 2>/dev/null | awk '{print $1}')"
  done < <(find "$BACKUP_ROOT" -mindepth 1 -maxdepth 1 -type d -name 'backup_*' | sort)
  [[ $found -eq 1 ]] || echo "  No backups found."
}

verify_backup() {
  local name="${1:-}"
  [[ -n "$name" ]] || { read -r -p "Enter backup name: " name; }
  valid_backup_name "$name" || die "Backup '$name' does not exist or has an invalid name."
  local manifest="$BACKUP_ROOT/$name/SHA256SUMS"
  [[ -f "$manifest" ]] || die "Checksum manifest is missing."
  log "Verifying $name"
  if (cd "$BACKUP_ROOT/$name" && sha256sum -c SHA256SUMS); then
    log "Verification passed for $name"
    echo "Verification successful: all recorded files match."
  else
    log "Verification FAILED for $name"
    echo "WARNING: One or more files are missing or changed."
    return 1
  fi
}

restore_backup() {
  local name="${1:-}" destination="${2:-}"
  [[ -n "$name" ]] || { read -r -p "Enter backup name to restore: " name; }
  valid_backup_name "$name" || die "Backup '$name' does not exist or has an invalid name."
  [[ -n "$destination" ]] || { read -r -p "Enter destination directory: " destination; }
  [[ -n "$destination" ]] || die "Destination cannot be empty."
  mkdir -p -- "$destination"

  echo "This will copy the selected backup contents into:"
  echo "  $destination"
  echo "Existing files with the same names may be overwritten."
  read -r -p "Continue? (y/N): " answer
  [[ "$answer" =~ ^[Yy]$ ]] || { echo "Restore cancelled."; return 0; }

  local item
  shopt -s nullglob
  for item in "$BACKUP_ROOT/$name"/*; do
    [[ "$(basename "$item")" == "SHA256SUMS" ]] && continue
    cp -a -- "$item" "$destination/"
  done
  shopt -u nullglob
  log "Restored $name into $destination"
  echo "Restore completed. Check the destination directory."
}

cleanup_old_backups() {
  local keep="${1:-$RETENTION_COUNT}"
  [[ "$keep" =~ ^[0-9]+$ ]] || die "Retention count must be a non-negative integer."
  local total=0 dir
  mapfile -t dirs < <(find "$BACKUP_ROOT" -mindepth 1 -maxdepth 1 -type d -name 'backup_*' | sort)
  total=${#dirs[@]}
  if (( total <= keep )); then
    echo "Nothing to delete. Found $total backup(s); retention is $keep."
    return
  fi
  echo "The following oldest backup(s) will be deleted:"
  local i
  for ((i=0; i<total-keep; i++)); do echo "  ${dirs[$i]}"; done
  read -r -p "Type DELETE to confirm: " answer
  [[ "$answer" == "DELETE" ]] || { echo "Cleanup cancelled."; return 0; }
  for ((i=0; i<total-keep; i++)); do
    rm -rf -- "${dirs[$i]}"
    log "Deleted old backup: ${dirs[$i]}"
  done
  echo "Old backup cleanup completed."
}

show_menu() {
  while true; do
    echo
    echo "=========================================="
    echo "     AUTOMATED BACKUP & RESTORE TOOL"
    echo "=========================================="
    echo "1. Create a new backup"
    echo "2. List available backups"
    echo "3. Verify a backup"
    echo "4. Restore a backup"
    echo "5. Delete old backups (retention)"
    echo "6. View activity log"
    echo "0. Exit"
    echo "------------------------------------------"
    read -r -p "Enter your choice: " choice
    case "$choice" in
      1) create_backup ;;
      2) list_backups ;;
      3) verify_backup ;;
      4) restore_backup ;;
      5) cleanup_old_backups ;;
      6) [[ -f "$LOG_FILE" ]] && cat "$LOG_FILE" || echo "No log entries yet." ;;
      0) echo "Goodbye."; break ;;
      *) echo "Invalid choice. Please select 0-6." ;;
    esac
  done
}

usage() {
  cat <<USAGE
Usage: $(basename "$0") [command]
Commands:
  menu                 Open interactive menu (default)
  backup               Create a backup
  list                 List backups
  verify BACKUP_NAME   Verify a backup
  restore NAME DEST    Restore backup into DEST (asks for confirmation)
  cleanup [KEEP_COUNT] Delete older backups after confirmation
USAGE
}

main() {
  case "${1:-menu}" in
    menu) show_menu ;;
    backup) create_backup ;;
    list) list_backups ;;
    verify) verify_backup "${2:-}" ;;
    restore) restore_backup "${2:-}" "${3:-}" ;;
    cleanup) cleanup_old_backups "${2:-$RETENTION_COUNT}" ;;
    -h|--help|help) usage ;;
    *) usage; exit 2 ;;
  esac
}

main "$@"
