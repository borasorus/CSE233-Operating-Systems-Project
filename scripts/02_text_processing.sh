#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"

DEMO_DIR="$PROJECT_ROOT/test_data/text_processing_demo"
LOG_DIR="$DEMO_DIR/logs"
NOTES_DIR="$DEMO_DIR/notes"
REPORT_FILE="$PROJECT_ROOT/reports/text_processing_report.txt"

mkdir -p "$LOG_DIR" "$NOTES_DIR" "$PROJECT_ROOT/reports"

ensure_sample_file() {
    local file_path="$1"

    if [[ -f "$file_path" && ! -L "$file_path" ]]; then
        echo "[INFO] File already exists: $file_path"
    elif [[ -e "$file_path" || -L "$file_path" ]]; then
        echo "[ERROR] Invalid file path: $file_path" >&2
        return 1
    else
        cat > "$file_path"
        echo "[OK] Created: $file_path"
    fi
}

echo "======================================"
echo "     SEARCHING AND TEXT PROCESSING"
echo "======================================"

ensure_sample_file "$LOG_DIR/server.log" <<'DATA'
2026-12-09 09:00:00 INFO Server started
2026-12-09 09:05:00 WARNING High memory usage
2026-12-09 09:10:00 ERROR Database connection failed
2026-12-09 09:11:00 INFO Retrying database connection
2026-12-09 09:10:00 ERROR Database connection failed
2026-12-09 09:15:00 INFO Database connection restored
2026-12-09 09:20:00 WARNING Disk space low
2026-12-09 09:25:00 INFO Backup completed
DATA

ensure_sample_file "$LOG_DIR/application.log" <<'DATA'
2026-12-09 10:00:00 INFO User login alice
2026-12-09 10:05:00 INFO User login bob
2026-12-09 10:10:00 ERROR Payment processing failed
2026-12-09 10:15:00 INFO User logout alice
2026-12-09 10:20:00 WARNING API response slow
2026-12-09 10:10:00 ERROR Payment processing failed
2026-12-09 10:30:00 INFO User login sara
DATA

ensure_sample_file "$NOTES_DIR/system_notes.txt" <<'DATA'
Linux is an open-source operating system kernel.
Ubuntu is a Linux distribution.
Log files help administrators troubleshoot system problems.
Bash scripts automate repetitive tasks.
DATA

LOG_FILE_COUNT="$(find "$LOG_DIR" -type f -name '*.log' | wc -l)"
FILES_WITH_ERRORS="$(grep -l 'ERROR' "$LOG_DIR"/*.log | wc -l)"
ERROR_LINE_COUNT="$(grep -h 'ERROR' "$LOG_DIR"/*.log | wc -l)"

{
    echo "======================================"
    echo "       TEXT PROCESSING REPORT"
    echo "======================================"

    echo
    echo "1. FIND FILES BY EXTENSION"

    find "$DEMO_DIR" -type f -name '*.log' -print | sort

    echo
    echo "2. FIND FILE BY NAME"

    find "$DEMO_DIR" -type f -name 'server.log' -print

    echo
    echo "3. SEARCH ERRORS AND WARNINGS"

    grep -nH -E 'ERROR|WARNING' "$LOG_DIR"/*.log

    echo
    echo "4. FIRST THREE LINES"

    head -n 3 "$LOG_DIR/server.log"

    echo
    echo "5. LAST THREE LINES"

    tail -n 3 "$LOG_DIR/server.log"

    echo
    echo "6. SORT AND COUNT DUPLICATE LINES"

    sort "$LOG_DIR/server.log" | uniq -c

    echo
    echo "7. COUNT LINES, WORDS AND BYTES"

    wc -l -w -c "$LOG_DIR/server.log" "$LOG_DIR/application.log"

    echo
    echo "8. PIPELINE: COUNT ERROR LINES"

    grep -h 'ERROR' "$LOG_DIR"/*.log | wc -l

    echo
    echo "9. SEARCH SUMMARY"

    printf "Total log files: %s\n" "$LOG_FILE_COUNT"
    printf "Files containing errors: %s\n" "$FILES_WITH_ERRORS"
    printf "Total error lines: %s\n" "$ERROR_LINE_COUNT"

    echo
    echo "======================================"
    echo "       REPORT COMPLETED"
    echo "======================================"

} | tee "$REPORT_FILE"

echo
echo "[OK] Report saved to: $REPORT_FILE"

