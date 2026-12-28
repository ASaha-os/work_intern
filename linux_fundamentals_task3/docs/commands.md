# Linux Administration – Command Reference

## 1. Filesystem Commands

| Command | Description |
|---|---|
| `pwd` | Display current directory |
| `ls -la` | List all files and details |
| `cd` | Change directory |
| `mkdir` | Create directory |
| `touch` | Create empty file |
| `cp` | Copy files |
| `mv` | Move or rename files |
| `rm` | Remove files |
| `find` | Search for files |
| `grep` | Search text inside files |

## 2. Permission and Ownership Commands

| Command | Description |
|---|---|
| `chmod 755 file` | Change file permissions |
| `chmod 644 file` | Set read/write for owner and read-only for others |
| `chown user:group file` | Change ownership |
| `ls -l` | View file permissions and ownership |

## 3. Backup Commands

| Command | Description |
|---|---|
| `tar -czf archive.tar.gz folder` | Create compressed archive |
| `tar -tzf archive.tar.gz` | List archive contents |
| `date` | Display current date and time |
| `mkdir -p backups` | Create backup directory |

## 4. Process Management Commands

| Command | Description |
|---|---|
| `ps aux` | Display running processes |
| `ps aux --forest` | Display process tree |
| `top` | Monitor processes |
| `htop` | Interactive process monitoring |
| `pgrep process` | Find process IDs |
| `kill PID` | Send termination signal to a process |

## 5. Service Management Commands

| Command | Description |
|---|---|
| `systemctl status apache2` | Check service status |
| `systemctl start apache2` | Start service |
| `systemctl stop apache2` | Stop service |
| `systemctl restart apache2` | Restart service |
| `systemctl enable apache2` | Enable service at boot |

Use `sudo` where required.

## 6. Logging Commands

| Command | Description |
|---|---|
| `journalctl` | View system journal |
| `journalctl -u apache2` | View Apache logs |
| `journalctl -n 50` | Show latest 50 entries |
| `journalctl -f` | Follow logs live |
| `tail -n 50 file` | Display last 50 lines |
| `grep "error" file` | Search for errors |

## 7. Network and Port Commands

| Command | Description |
|---|---|
| `ss -ltnp` | Display listening TCP ports and processes |
| `ss -ltnp \| grep ':80'` | Inspect port 80 |
| `sudo ss -ltnp` | Show process information with elevated privileges |

## Conclusion

These commands form the foundation of Linux system administration and are useful for filesystem operations, backup automation, process monitoring, service management, and troubleshooting.