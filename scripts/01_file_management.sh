#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"
DEMO_DIR="$PROJECT_ROOT/test_data/file_management_demo"

echo "======================================"
echo "   DIRECTORY AND FILE MANAGEMENT"
echo "======================================"

echo "Project directory: $PROJECT_ROOT"
echo "Demo directory: $DEMO_DIR"

ensure_directory() {
    local dir="$1"

    if [[ -d "$dir" ]]; then
        echo "[INFO] Directory already exists: $dir"
    elif [[ -e "$dir" || -L "$dir" ]]; then
        echo "[ERROR] Path exists but is not a directory: $dir" >&2
        return 1
    else
        mkdir -- "$dir"
        echo "[OK] Created directory: $dir"
    fi
}

echo
echo "Creating project directories..."

ensure_directory "$DEMO_DIR"

(
    cd -- "$DEMO_DIR"

    for dir in input working archive output; do
        ensure_directory "$dir"
    done
)

echo "Directory creation completed."

ensure_file() {
    local file_path="$1"
    local file_content="$2"

    if [[ -f "$file_path" && ! -L "$file_path" ]]; then
        echo "[INFO] File already exists: $file_path"
    elif [[ -e "$file_path" || -L "$file_path" ]]; then
        echo "[ERROR] Path exists but is not a regular file: $file_path" >&2
        return 1
    else
        printf '%s\n' "$file_content" > "$file_path"
        echo "[OK] Created file: $file_path"
    fi
}

echo
echo "Creating sample files..."

ensure_file "$DEMO_DIR/input/notes.txt" \
    "Operating Systems project sample notes."

if [[ -e "$DEMO_DIR/archive/final_draft.txt" ||
      -L "$DEMO_DIR/archive/final_draft.txt" ||
      -e "$DEMO_DIR/archive/draft.txt" ||
      -L "$DEMO_DIR/archive/draft.txt" ]]; then

    echo "[INFO] Draft is already in the archive."
else
    ensure_file "$DEMO_DIR/input/draft.txt" \
        "This draft will be moved and renamed."
fi

echo "Sample file creation completed."

safe_copy() {
    local source="$1"
    local destination="$2"

    if [[ -e "$destination" || -L "$destination" ]]; then
        echo "[INFO] Copy destination already exists: $destination"
        return 0
    fi

    if [[ ! -f "$source" || -L "$source" ]]; then
        echo "[ERROR] Source file not found or invalid: $source" >&2
        return 1
    fi

    cp -- "$source" "$destination"
    echo "[OK] Copied: $source -> $destination"
}

safe_move() {
    local source="$1"
    local destination="$2"

    if [[ -e "$destination" || -L "$destination" ]]; then
        echo "[INFO] Move destination already exists: $destination"
        return 0
    fi

    if [[ ! -f "$source" || -L "$source" ]]; then
        echo "[ERROR] Source file not found or invalid: $source" >&2
        return 1
    fi

    mv -- "$source" "$destination"
    echo "[OK] Moved: $source -> $destination"
}

safe_rename() {
    local old_path="$1"
    local new_path="$2"

    if [[ -e "$new_path" || -L "$new_path" ]]; then
        echo "[INFO] Rename destination already exists: $new_path"
        return 0
    fi

    if [[ ! -f "$old_path" || -L "$old_path" ]]; then
        echo "[ERROR] Original file not found or invalid: $old_path" >&2
        return 1
    fi

    mv -- "$old_path" "$new_path"
    echo "[OK] Renamed: $old_path -> $new_path"
}

echo
echo "Performing file operations..."

safe_copy "$DEMO_DIR/input/notes.txt" \
          "$DEMO_DIR/working/notes_copy.txt"

if [[ -e "$DEMO_DIR/archive/final_draft.txt" ||
      -L "$DEMO_DIR/archive/final_draft.txt" ]]; then

    echo "[INFO] Draft already moved and renamed."
else
    safe_move "$DEMO_DIR/input/draft.txt" \
              "$DEMO_DIR/archive/draft.txt"

    safe_rename "$DEMO_DIR/archive/draft.txt" \
                "$DEMO_DIR/archive/final_draft.txt"
fi

echo "File operations completed."

remove_test_file() {
    local target="$DEMO_DIR/output/temporary_test_file.txt"
    local expected_content="Temporary file created for deletion testing."

    echo
    echo "Testing safe file deletion..."

    if [[ ! -e "$target" && ! -L "$target" ]]; then
        printf '%s\n' "$expected_content" > "$target"
        echo "[OK] Created temporary test file."
    elif [[ -L "$target" || ! -f "$target" ]]; then
        echo "[ERROR] Unexpected file type. Refusing deletion." >&2
        return 1
    fi

    if grep -Fxq -- "$expected_content" "$target"; then
        rm -- "$target"
        echo "[OK] Temporary test file removed."
    else
        echo "[ERROR] File content does not match. Refusing deletion." >&2
        return 1
    fi

    if [[ ! -e "$target" && ! -L "$target" ]]; then
        echo "[OK] Deletion verified."
    else
        echo "[ERROR] File still exists." >&2
        return 1
    fi
}

remove_test_file

echo
echo "======================================"
echo "       FINAL DIRECTORY STRUCTURE"
echo "======================================"

find "$DEMO_DIR" -maxdepth 2 -print | sort

echo
echo "Directory and file management completed."
