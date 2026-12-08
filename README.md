# DecodeLabs – DevOps Project 1

**Project:** Linux & Command Line Basics  
**Batch:** 2026  
**Repository name:** `decodelabs_tasks`

This repository contains a practical, repeatable implementation of the Linux command-line tasks in the DecodeLabs Project 1 training kit.

## Learning objectives

- Navigate the Linux filesystem with `pwd`, `cd`, and `ls`.
- Create and inspect files and directories with `mkdir`, `touch`, and `cat`.
- Copy and rename files with `cp` and `mv`.
- Understand common Linux directories and basic permissions.
- View logs with `cat`, `head`, `tail`, and `less`.
- Use safe deletion practices with `rm`.

## Repository layout

```text
decodelabs_tasks/
├── README.md
├── .gitignore
├── app/
│   ├── config.conf
│   └── logs/
│       └── server.bak
├── docs/
│   └── linux-command-notes.md
├── evidence/
│   └── expected-output.txt
└── scripts/
    ├── setup.sh
    └── practice.sh
```

## Run the practical task

Run these commands in a Linux terminal (Ubuntu, Debian, Kali, or WSL):

```bash
cd decodelabs_tasks
chmod +x scripts/*.sh
./scripts/setup.sh
```

The setup script creates the exercise structure inside this repository's `app/` directory. It does **not** write to the system-wide `/app` path, so it does not require `sudo` and is safe to run from your project folder.

Then inspect the results:

```bash
pwd
ls -R app
cat app/logs/server.bak
ls -l app/config.conf
```

To practice the additional commands:

```bash
./scripts/practice.sh
```

## PDF checklist mapping (page 14)

| Training-kit step | Implemented as |
|---|---|
| Scaffold: `mkdir -p /app/logs` | Creates `app/logs/` in this repository |
| Config: `touch /app/config.conf` | Creates `app/config.conf` |
| Inject: `echo "Started" > /app/logs/server.log` | Writes `Started` to `app/logs/server.log` |
| Verify: `pwd` and `ls -R /app` | Prints the working directory and recursively lists `app/` |
| Backup: `mv .../server.log .../server.bak` | Renames the log to `app/logs/server.bak` |
| Audit: `ls -l /app/config.conf` | Displays the config file's permissions and metadata |

> Note: The PDF uses the absolute path `/app`. This repository uses a project-local `app/` folder to avoid requiring administrator privileges or changing your machine's root filesystem. The operations are otherwise equivalent.

## Before submission

1. Run `scripts/setup.sh` in Linux/WSL and check the output.
2. Review the files and add any terminal screenshots your instructor specifically requests.
3. Create a public or instructor-approved private GitHub repository named **`decodelabs_tasks`**.
4. Push this project to GitHub (commands below).
5. Paste your actual GitHub repository URL into the submission form.

### Push to GitHub

Create an empty repository named `decodelabs_tasks` on GitHub, then run the following from this folder. Replace the URL with your own repository URL:

```bash
git init
git add .
git commit -m "Complete DecodeLabs DevOps Project 1"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/decodelabs_tasks.git
git push -u origin main
```

Do not submit the placeholder URL. Submit the real URL shown on your GitHub repository page after the push succeeds.
