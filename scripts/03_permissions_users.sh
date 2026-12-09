#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"

DEMO_DIR="$PROJECT_ROOT/test_data/permissions_demo"
TEST_FILE="$DEMO_DIR/permission_test.txt"
TEST_DIRECTORY="$DEMO_DIR/shared_directory"

DEMO_USER="osproj_demo_user"
DEMO_GROUP="osproj_demo_group"
EXTRA_GROUP="osproj_extra_group"

CURRENT_USER="$(whoami)"
CURRENT_GROUP="$(id -gn)"

CREATED_USER=0
CREATED_DEMO_GROUP=0
CREATED_EXTRA_GROUP=0

cleanup_admin_objects() {
    if (( CREATED_USER )); then
        if sudo userdel "$DEMO_USER"; then
            echo "[OK] Temporary user removed."
        else
            echo "[ERROR] Could not remove temporary user." >&2
        fi
    fi

    if (( CREATED_EXTRA_GROUP )); then
        if sudo groupdel "$EXTRA_GROUP"; then
            echo "[OK] Temporary extra group removed."
        else
            echo "[ERROR] Could not remove extra group." >&2
        fi
    fi

    if (( CREATED_DEMO_GROUP )); then
        if sudo groupdel "$DEMO_GROUP"; then
            echo "[OK] Temporary primary group removed."
        else
            echo "[ERROR] Could not remove primary group." >&2
        fi
    fi
}

trap cleanup_admin_objects EXIT

echo "======================================"
echo "   PERMISSIONS AND USER MANAGEMENT"
echo "======================================"

mkdir -p "$DEMO_DIR" "$TEST_DIRECTORY"

if [[ -L "$TEST_FILE" || ( -e "$TEST_FILE" && ! -f "$TEST_FILE" ) ]]; then
    echo "[ERROR] Invalid test file path." >&2
    exit 1
elif [[ ! -e "$TEST_FILE" ]]; then
    printf '%s\n' "Operating Systems permissions demonstration." > "$TEST_FILE"
    echo "[OK] Created test file."
else
    echo "[INFO] Test file already exists."
fi

chgrp "$CURRENT_GROUP" "$TEST_FILE"

echo
echo "1. INITIAL PERMISSIONS"

stat -c 'Mode: %A (%a) | Owner: %U | Group: %G | File: %n' "$TEST_FILE"

echo
echo "2. NUMERIC PERMISSIONS"

chmod 600 "$TEST_FILE"
echo "[OK] Applied chmod 600"
stat -c '%A (%a) %n' "$TEST_FILE"

chmod 640 "$TEST_FILE"
echo "[OK] Applied chmod 640"
stat -c '%A (%a) %n' "$TEST_FILE"

chmod 750 "$TEST_DIRECTORY"
echo "[OK] Applied chmod 750 to directory"
stat -c '%A (%a) %n' "$TEST_DIRECTORY"

echo
echo "3. SYMBOLIC PERMISSIONS"

chmod g+w "$TEST_FILE"
echo "[OK] Applied chmod g+w"
stat -c '%A (%a) %n' "$TEST_FILE"

chmod g-w "$TEST_FILE"
echo "[OK] Applied chmod g-w"
stat -c '%A (%a) %n' "$TEST_FILE"

echo
echo "4. PERMISSION ACCESS CHECKS"

if [[ -r "$TEST_FILE" ]]; then
    echo "[OK] Current user can read the file."
fi

if [[ -w "$TEST_FILE" ]]; then
    echo "[OK] Current user can write to the file."
fi

if [[ -x "$TEST_DIRECTORY" ]]; then
    echo "[OK] Current user can access the directory."
fi

echo
echo "5. CURRENT USER INFORMATION"

echo "Username:"
whoami

echo
echo "User ID and group information:"
id

echo
echo "Current groups:"
groups

echo
echo "User account details:"
getent passwd "$CURRENT_USER"

echo
echo "Primary group details:"
getent group "$CURRENT_GROUP"

echo
echo "6. TEMPORARY USER AND GROUP ADMINISTRATION"

if getent passwd "$DEMO_USER" >/dev/null; then
    echo "[ERROR] Test username already exists. Refusing to continue." >&2
    exit 1
fi

if getent group "$DEMO_GROUP" >/dev/null ||
   getent group "$EXTRA_GROUP" >/dev/null; then
    echo "[ERROR] Test group already exists. Refusing to continue." >&2
    exit 1
fi

sudo -v

sudo groupadd "$DEMO_GROUP"
CREATED_DEMO_GROUP=1
echo "[OK] Created temporary primary group."

sudo groupadd "$EXTRA_GROUP"
CREATED_EXTRA_GROUP=1
echo "[OK] Created temporary extra group."

sudo useradd --no-create-home --no-user-group \
    --gid "$DEMO_GROUP" \
    --shell /usr/sbin/nologin \
    "$DEMO_USER"

CREATED_USER=1
echo "[OK] Created temporary non-login user."

sudo usermod --append --groups "$EXTRA_GROUP" "$DEMO_USER"
echo "[OK] Added temporary user to extra group."

echo
echo "Temporary user information:"
id "$DEMO_USER"

echo
echo "Temporary primary group:"
getent group "$DEMO_GROUP"

echo
echo "Temporary extra group:"
getent group "$EXTRA_GROUP"

echo
echo "7. FINAL PERMISSIONS"

ls -ld "$TEST_DIRECTORY"
ls -l "$TEST_FILE"

echo
echo "Permissions and user management completed."
echo "Temporary administration accounts will now be removed."
