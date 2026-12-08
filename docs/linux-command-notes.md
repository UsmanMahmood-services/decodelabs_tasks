# Linux command-line notes

## Navigation

- `pwd` – print the current working directory.
- `cd /path` – change to a directory.
- `cd ~` – go to the current user's home directory.
- `cd ..` – move to the parent directory.
- `ls` – list directory contents.
- `ls -la` – include hidden files and detailed metadata.
- `ls -R path` – list a directory recursively.

## Files and directories

- `mkdir -p path/to/dir` – create directories, including missing parents.
- `touch file` – create an empty file or update its timestamp.
- `cat file` – print a file's contents.
- `cp source destination` – copy a file.
- `mv old new` – move or rename a file.
- `rm -i file` – ask before deleting a file.

**Safety:** Check `pwd` and list the target before deleting anything. Avoid `rm -rf` unless you fully understand and have verified the exact target; Linux has no recycle bin by default.

## Viewing logs

- `head -n 10 file` – show the first ten lines.
- `tail -n 10 file` – show the last ten lines.
- `tail -f file` – follow new log entries in real time; press `Ctrl+C` to stop.
- `less file` – scroll/search through a file; press `q` to quit.

## Users and permissions

- `whoami` – print the current username.
- `id` – show user and group IDs.
- `chmod 754 file` – owner: read/write/execute; group: read/execute; others: read only.
- `chmod 640 file` – owner: read/write; group: read; others: no access.
- `chown user:group file` – change ownership (often requires elevated privileges).

Permission digits: read = 4, write = 2, execute = 1. Add the values for each class (owner, group, others).

## Common filesystem locations

- `/` – filesystem root.
- `/bin` and `/sbin` – essential command binaries on many Linux systems.
- `/etc` – system-wide configuration.
- `/home` – users' home directories.
- `/root` – root user's home directory.
- `/tmp` – temporary files.
- `/usr` – user-space applications and shared resources.
- `/var` – variable data, including many logs.
- `/dev` – device files.
- `/boot` – boot-related files.
