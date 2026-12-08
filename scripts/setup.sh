#!/usr/bin/env bash
set -euo pipefail

# Run from any directory; all exercise files are created inside this repository.
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$REPO_ROOT/app"
LOG_DIR="$APP_DIR/logs"

printf '%s\n' '== DecodeLabs Project 1: setup =='
printf 'Working directory: '
pwd

# 1. Scaffold directories.
mkdir -p "$LOG_DIR"

# 2. Create the configuration placeholder if it does not exist.
touch "$APP_DIR/config.conf"

# 3. Write a startup message to the log.
printf '%s\n' 'Started' > "$LOG_DIR/server.log"

# 4. Verify the directory structure.
printf '\n%s\n' '== Directory listing (equivalent to ls -R /app) =='
ls -R "$APP_DIR"

# 5. Back up/rename the log file.
mv "$LOG_DIR/server.log" "$LOG_DIR/server.bak"

# 6. Audit the config file permissions and metadata.
printf '\n%s\n' '== Config file audit (equivalent to ls -l /app/config.conf) =='
ls -l "$APP_DIR/config.conf"

printf '\n%s\n' '== Backup contents =='
cat "$LOG_DIR/server.bak"
printf '\n%s\n' 'Setup completed successfully.'
