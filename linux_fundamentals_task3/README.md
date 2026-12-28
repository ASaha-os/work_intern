# Linux System Administration – Practical Assignment

## Overview

This repository contains my practical implementation of Linux System Administration tasks. The assignment focuses on filesystem management, shell scripting, backup automation, process monitoring, service management, and troubleshooting.

The objective is to gain hands-on experience with essential Linux administration commands and understand how to diagnose and resolve common system issues.

## Technologies and Tools Used

- Operating System: Ubuntu Linux
- Shell: Bash
- Version Control: Git and GitHub
- Archive Utility: tar
- Process Management: ps, top, htop, kill
- Service Management: systemctl
- Log Management: journalctl
- File Management: chmod, chown, cp, mv, find, grep

## Project Structure

```text
linux-system-administration/
│
|──docs/
|   └── commands.md
|
├── filesys_bckup/
│   ├── README.md
│   ├── backup.sh
│   
├── process_service/
│   ├── README.md
│   ├── runbook.md
│ 
|── screenshots/
|
│── setup.sh
|
|── README.md

```

## One-Command Setup (Ubuntu)

From the `linux_fundamentals_task3` directory, run:

```bash
bash setup.sh
```

The script installs Apache2, enables and starts the service, creates a test page at `http://localhost/task3-test/`, creates sample data in `~/important-data/`, and runs `filesys_bckup/backup.sh` to create a timestamped archive in `~/backups/`. It uses `sudo` for system changes and should be run as your regular user.

## Task 1: Filesystem Management and Backup Automation

### Objectives

- Navigate the Linux filesystem.
- Create, move, copy, and search files.
- Manage file permissions using chmod.
- Manage file ownership using chown.
- Develop a Bash script to automate folder backups.
- Generate timestamped compressed archives.

### Implementation

A Bash script named `backup.sh` was created to automate the backup of the `important-data` directory.

The script:
1. Defines the source and backup destination.
2. Generates a timestamp.
3. Creates the backup directory if it does not exist.
4. Checks whether the source directory exists.
5. Creates a compressed `.tar.gz` archive.
6. Displays the backup result.

### Execution

```bash
chmod +x backup.sh
./backup.sh
```

### Verification

```bash
ls -lh ~/backups/
tar -tzf ~/backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz
```

Each execution should generate a new timestamped archive.

**Screenshots:**

- Directory and file operations
- File permissions and ownership
- Backup script
- Successful backup execution
- Generated timestamped archives

See [Task 1 Documentation](filesys_bckup/README.md).

---

## Task 2: Process and Service Management

### Objectives

- Inspect running processes.
- Monitor system resources.
- Terminate processes safely.
- Start, stop, restart, and enable Linux services.
- Inspect service logs.
- Intentionally create and troubleshoot a service failure.

### Commands Used

```bash
ps aux
top
htop
kill PID

sudo systemctl status apache2
sudo systemctl start apache2
sudo systemctl stop apache2
sudo systemctl restart apache2
sudo systemctl enable apache2

sudo journalctl -u apache2 -n 50 --no-pager
sudo ss -ltnp
```

### Troubleshooting Scenario

A port conflict was intentionally created by starting a temporary Python HTTP server on port 80.

When Apache2 was started, it failed because the port was already occupied.

The issue was diagnosed using:

- `systemctl` to inspect service status.
- `journalctl` to inspect service logs.
- `ss` to identify the process listening on port 80.

The conflicting Python server was stopped, and Apache2 was restarted successfully.

See [Task 2 Documentation](process_service/README.md) and the [Troubleshooting Runbook](process_service/runbook.md).

---

## Learning Outcomes

Through this practical assignment, I worked on:

- Understanding the Linux filesystem hierarchy.
- Managing files, directories, permissions, and ownership.
- Writing and executing Bash scripts.
- Automating backups using timestamps.
- Monitoring and terminating processes.
- Managing Linux services with systemctl.
- Reading and analyzing system logs.
- Identifying and resolving port conflicts.
- Documenting technical procedures using Markdown.
- Managing project documentation using Git and GitHub.

## Conclusion

This project demonstrates practical knowledge of fundamental Linux system administration operations, including filesystem management, backup automation, process control, service management, and troubleshooting.

The assignment helped develop hands-on experience with Linux command-line tools and basic system maintenance procedures.

## Screenshots

Screenshots documenting the commands and results for the practical tasks:

- `file_create.png` — Creating a file in the Linux filesystem.
- `change_permission.png` — Updating file permissions.
- `backup_execution.png` — Running the automated backup script.
- `apache_server.png` — Apache server setup or access.
- `service_running.png` — Confirming the service is running.
- `port80_binding_error.png` — The port 80 binding error during troubleshooting.
- `active_process.png` — Viewing active processes.
- `setup.sh .png` — Running the one-command setup script and confirming its results.

All images are in the [`screenshots/`](screenshots/) folder.

---

**Project:** Linux System Administration Practical Assignment  
**Platform:** Ubuntu Linux  
**Repository:** Linux System Administration
