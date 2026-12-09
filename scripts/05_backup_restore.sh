#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"

SOURCE_DIR="$PROJECT_ROOT/test_data/backup_source"
BACKUP_DIR="$PROJECT_ROOT/test_data/backups"
RESTORE_DIR="$PROJECT_ROOT/test_data/restore_test"

DATE_TAG="$(date +%Y%m%d_%H%M%S)_$$"
BACKUP_FILE="$BACKUP_DIR/backup_$DATE_TAG.tar.gz"

mkdir -p "$BACKUP_DIR" "$PROJECT_ROOT/reports"

echo "======================================"
echo "       AUTOMATED BACKUP SYSTEM"
echo "======================================"

if [[ ! -d "$SOURCE_DIR" ]]; then
    mkdir -p "$SOURCE_DIR"
    printf '%s\n' "Important project data" > "$SOURCE_DIR/data.txt"
    printf '%s\n' "Backup demonstration file" > "$SOURCE_DIR/notes.txt"
    echo "[OK] Created sample source directory."
fi

if [[ ! -f "$SOURCE_DIR/data.txt" ]]; then
    echo "[ERROR] Required source file is missing." >&2
    exit 1
fi

backup_directory() {
    local source="$1"
    local destination="$2"

    if [[ ! -d "$source" ]]; then
        echo "[ERROR] Source directory does not exist: $source" >&2
        return 1
    fi

    if [[ -z "$(find "$source" -type f -print -quit)" ]]; then
        echo "[ERROR] Source directory is empty." >&2
        return 1
    fi

    if tar -czf "$destination" -C "$(dirname "$source")" "$(basename "$source")"; then
        echo "[OK] Backup created: $destination"
    else
        echo "[ERROR] Backup creation failed." >&2
        return 1
    fi
}

echo
echo "1. CREATING BACKUP"

backup_directory "$SOURCE_DIR" "$BACKUP_FILE"

echo
echo "2. VERIFYING BACKUP"

tar -tzf "$BACKUP_FILE"
echo "[OK] Backup archive verified."

echo
echo "3. RESTORING SELECTED FILES"

mkdir -p "$RESTORE_DIR"

tar -xzf "$BACKUP_FILE" -C "$RESTORE_DIR" backup_source/data.txt

if cmp -s "$SOURCE_DIR/data.txt" "$RESTORE_DIR/backup_source/data.txt"; then
    echo "[OK] Restored file matches the original."
else
    echo "[ERROR] Restored file verification failed." >&2
    exit 1
fi

echo
echo "4. TESTING MISSING SOURCE DIRECTORY"

MISSING_DIR="$PROJECT_ROOT/test_data/nonexistent_backup_source"

if backup_directory "$MISSING_DIR" "$BACKUP_DIR/invalid_backup.tar.gz"; then
    echo "[ERROR] Missing source test unexpectedly succeeded." >&2
    exit 1
else
    echo "[OK] Missing source directory correctly rejected."
fi

echo
echo "5. BACKUP SUMMARY"

printf "Source directory: %s\n" "$SOURCE_DIR"
printf "Backup archive: %s\n" "$BACKUP_FILE"
printf "Restoration directory: %s\n" "$RESTORE_DIR"

echo
echo "Backup and restoration completed successfully."
