#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PRACTICE_DIR="$REPO_ROOT/app/practice"

mkdir -p "$PRACTICE_DIR/nested"
printf '%s\n' 'Linux CLI practice file' > "$PRACTICE_DIR/notes.txt"
cp "$PRACTICE_DIR/notes.txt" "$PRACTICE_DIR/notes-copy.txt"
mv "$PRACTICE_DIR/notes-copy.txt" "$PRACTICE_DIR/notes-backup.txt"

printf '%s\n' '== Current user =='
whoami
printf '\n%s\n' '== Current directory =='
pwd
printf '\n%s\n' '== Detailed listing =='
ls -la "$PRACTICE_DIR"
printf '\n%s\n' '== File contents =='
cat "$PRACTICE_DIR/notes.txt"
printf '\n%s\n' '== First/last lines =='
head -n 1 "$PRACTICE_DIR/notes.txt"
tail -n 1 "$PRACTICE_DIR/notes.txt"
printf '\n%s\n' '== Permissions =='
chmod 640 "$PRACTICE_DIR/notes.txt"
ls -l "$PRACTICE_DIR/notes.txt"
printf '\n%s\n' 'Practice complete. No files were deleted.'
