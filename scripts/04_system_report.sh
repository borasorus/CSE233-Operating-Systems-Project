#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"
REPORT_FILE="$PROJECT_ROOT/reports/system_report.txt"

mkdir -p "$PROJECT_ROOT/reports"

{
    echo "======================================"
    echo "       SYSTEM INFORMATION REPORT"
    echo "======================================"

    echo
    echo "1. CURRENT USER"
    whoami

    echo
    echo "2. DATE AND TIME"
    date

    echo
    echo "3. HOSTNAME"
    hostname

    echo
    echo "4. CURRENT WORKING DIRECTORY"
    pwd

    echo
    echo "5. DISK USAGE"
    df -h "$PROJECT_ROOT"

    echo
    echo "6. MEMORY USAGE"
    free -h

    echo
    echo "7. RUNNING PROCESSES"
    ps -eo pid,ppid,user,stat,%cpu,%mem,comm --sort=-%cpu | sed -n '1,11p'

    echo
    echo "======================================"
    echo "       REPORT COMPLETED"
    echo "======================================"

} | tee "$REPORT_FILE"

echo
echo "[OK] System report saved to: $REPORT_FILE"
