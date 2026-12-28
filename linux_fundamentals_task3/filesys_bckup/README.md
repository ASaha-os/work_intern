# Task 1 – Linux Filesystem Management and Backup Automation

## 1. Objective

The objective of this task is to understand Linux filesystem operations, manage file permissions and ownership, and create a Bash script that generates timestamped compressed backups of a directory.

## 2. Environment

- Operating System: Ubuntu Linux
- Shell: Bash
- Backup Utility: tar
- Scripting Language: Bash

## 3. Filesystem Management

### Directory Navigation

Commands used:

```bash
pwd
ls -la
cd /path/to/directory
```

Explanation:

- `pwd`: Displays the current working directory.
- `ls -la`: Lists all files, including hidden files, with detailed information.
- `cd`: Changes the current directory.

### File and Directory Operations

```bash
mkdir -p practice/source practice/destination

touch practice/source/file1.txt

echo "Linux administration assignment" > practice/source/file1.txt

cp practice/source/file1.txt practice/destination/

mv practice/source/file2.txt practice/destination/

find practice -name "*.txt"

grep -r "Linux" practice/
```

Explanation:

- `mkdir`: Creates directories.
- `touch`: Creates empty files.
- `echo`: Writes text into files.
- `cp`: Copies files.
- `mv`: Moves files.
- `find`: Searches for files.
- `grep`: Searches for text inside files.

## 4. File Permissions and Ownership

### View Permissions

```bash
ls -l
```

### Change Permissions

```bash
chmod 700 file1.txt
chmod 644 file1.txt
```

### Change Ownership

```bash
sudo chown $USER:$USER file1.txt
```

Permission reference:

| Permission | Value |
|---|---|
| Read | 4 |
| Write | 2 |
| Execute | 1 |
| Read + Write | 6 |
| Read + Execute | 5 |
| Full permissions | 7 |

## 5. Backup Script Implementation

A Bash script named `backup.sh` was created to automate directory backups.

### Source Directory

```text
~/important-data/
```

### Backup Destination

```text
~/backups/
```

### Script Functionality

1. Defines the source directory.
2. Defines the backup destination.
3. Generates a timestamp using the date command.
4. Creates the backup directory.
5. Checks whether the source directory exists.
6. Uses tar to generate a compressed archive.
7. Displays a success or failure message.

### Execute the Script

```bash
chmod +x backup.sh
./backup.sh
```

### Expected Output

```text
Backup completed successfully!
Archive: /home/username/backups/backup_2026-12-25_11-30-00.tar.gz
```

The timestamp shown above is an example.

## 6. Backup Verification

Execute the script multiple times:

```bash
./backup.sh
sleep 2
./backup.sh
```

List the generated archives:

```bash
ls -lh ~/backups/
```

Verify archive contents:

```bash
tar -tzf "$(ls -t ~/backups/backup_*.tar.gz | head -1)"
```

Expected result:

- A compressed archive is generated.
- The archive filename contains a timestamp.
- Each execution generates a new archive.
- Archive contents can be listed successfully.

## 7. Conclusion

This task provided practical experience with Linux filesystem management, permissions, ownership, and Bash scripting.

The backup script demonstrates how directory backups can be automated using timestamped compressed archives.