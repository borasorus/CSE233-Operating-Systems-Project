#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"
SCRIPTS_DIR="$PROJECT_ROOT/scripts"

show_help() {
    echo "Linux System Manager"
    echo "Usage: ./scripts/06_os_manager.sh [--help|--all]"
    echo "--help  Display this help message"
    echo "--all   Run all five automation scripts"
}

run_script() {
    local script_name="$1"
    local script_path="$SCRIPTS_DIR/$script_name"

    if [[ ! -f "$script_path" ]]; then
        echo "[ERROR] Script not found: $script_path" >&2
        return 1
    fi

    echo
    echo "======================================"
    echo "Running: $script_name"
    echo "======================================"

    if bash "$script_path"; then
        echo "[SUCCESS] $script_name completed."
        return 0
    else
        local status=$?
        echo "[ERROR] $script_name failed with status $status." >&2
        return "$status"
    fi
}

run_all() {
    local failures=0

    for script_name in \
        01_file_management.sh \
        02_text_processing.sh \
        03_permissions_users.sh \
        04_system_report.sh \
        05_backup_restore.sh
    do
        if ! run_script "$script_name"; then
            failures=$((failures + 1))
        fi
    done

    if (( failures == 0 )); then
        echo
        echo "[SUCCESS] All automation tasks completed."
        return 0
    else
        echo
        echo "[WARNING] $failures automation task(s) failed."
        return 1
    fi
}

show_reports() {
    echo
    echo "Available project reports:"

    find "$PROJECT_ROOT/reports" -maxdepth 1 -type f -print | sort
}

safe_cleanup() {
    local target="$PROJECT_ROOT/test_data/file_management_demo/output/temporary_test_file.txt"
    local expected="Temporary file created for deletion testing."
    local confirmation

    echo

    if [[ ! -e "$target" && ! -L "$target" ]]; then
        echo "[INFO] No temporary test file exists."
        return 0
    fi

    if [[ -L "$target" || ! -f "$target" ]]; then
        echo "[ERROR] Invalid file type. Deletion refused." >&2
        return 1
    fi

    if ! grep -Fxq -- "$expected" "$target"; then
        echo "[ERROR] File verification failed. Deletion refused." >&2
        return 1
    fi

    read -r -p "Type DELETE to remove the designated test file: " confirmation

    if [[ "$confirmation" == "DELETE" ]]; then
        rm -- "$target"
        echo "[SUCCESS] Temporary test file removed."
    else
        echo "[INFO] Deletion cancelled."
    fi
}

show_menu() {
    echo
    echo "======================================"
    echo "       LINUX SYSTEM MANAGER"
    echo "======================================"
    echo "1. File Management"
    echo "2. Text Processing"
    echo "3. Permissions and Users"
    echo "4. System Information"
    echo "5. Backup and Restoration"
    echo "6. Run All Tasks"
    echo "7. Safe Temporary File Cleanup"
    echo "8. View Project Reports"
    echo "0. Exit"
    echo "======================================"
}

if (( $# > 1 )); then
    echo "[ERROR] Too many arguments." >&2
    show_help
    exit 2
fi

case "${1:-}" in
    --help)
        show_help
        exit 0
        ;;
    --all)
        if run_all; then
            exit 0
        else
            exit 1
        fi
        ;;
    "")
        ;;
    *)
        echo "[ERROR] Invalid argument: $1" >&2
        show_help
        exit 2
        ;;
esac

while true; do
    show_menu

    if ! read -r -p "Enter your choice: " choice; then
        echo
        echo "Input ended. Exiting."
        break
    fi

    case "$choice" in
        1)
            run_script "01_file_management.sh" || true
            ;;
        2)
            run_script "02_text_processing.sh" || true
            ;;
        3)
            run_script "03_permissions_users.sh" || true
            ;;
        4)
            run_script "04_system_report.sh" || true
            ;;
        5)
            run_script "05_backup_restore.sh" || true
            ;;
        6)
            run_all || true
            ;;
        7)
            safe_cleanup || true
            ;;
        8)
            show_reports
            ;;
        0)
            echo "Exiting Linux System Manager."
            exit 0
            ;;
        *)
            echo "[ERROR] Invalid choice. Enter a number from 0 to 8."
            ;;
    esac
done
