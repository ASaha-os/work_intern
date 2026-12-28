# Task 2 – Linux Process and Service Management

## 1. Objective

The objective of this task is to understand Linux process management, monitor running processes, manage system services, inspect logs, and troubleshoot a service failure.

## 2. Environment

- Operating System: Ubuntu Linux
- Service: Apache2
- Process Tools: ps, top, htop, kill
- Service Tool: systemctl
- Logging Tool: journalctl

## 3. Process Management

### Inspect Running Processes

```bash
ps aux
```

Displays information about currently running processes.

### Process Tree

```bash
ps aux --forest
```

Displays processes in a hierarchical tree.

### Monitor System Processes

```bash
top
```

Or:

```bash
htop
```

These tools display CPU usage, memory usage, and running processes.

### Create a Test Process

```bash
sleep 500 &
```

### Find Process ID

```bash
pgrep -a sleep
```

### Terminate the Process

```bash
kill PID
```

Replace PID with the actual process ID.

Verify:

```bash
pgrep -a sleep
```

## 4. Service Management Using systemctl

Apache2 was used to demonstrate Linux service management.

### Install Apache2

```bash
sudo apt update
sudo apt install -y apache2
```

### Check Service Status

```bash
sudo systemctl status apache2
```

### Start Service

```bash
sudo systemctl start apache2
```

### Stop Service

```bash
sudo systemctl stop apache2
```

### Restart Service

```bash
sudo systemctl restart apache2
```

### Enable Service at Boot

```bash
sudo systemctl enable apache2
```

### Verify Service

```bash
sudo systemctl status apache2
```

## 5. Service Failure Simulation

### Scenario: Port Conflict

A port conflict was intentionally created to demonstrate service troubleshooting.

Apache2 normally listens on port 80. A temporary Python HTTP server was started on the same port.

Start the temporary server:

```bash
sudo python3 -m http.server 80 --bind 0.0.0.0
```

Keep it running in one terminal.

In another terminal, attempt to start Apache:

```bash
sudo systemctl start apache2
```

Apache should fail to start because port 80 is occupied.

## 6. Troubleshooting and Diagnosis

### Check Apache Status

```bash
sudo systemctl status apache2
```

### Inspect Apache Logs

```bash
sudo journalctl -u apache2 -n 50 --no-pager
```

### Inspect System Logs

```bash
sudo journalctl -xe --no-pager
```

### Identify the Port Conflict

```bash
sudo ss -ltnp | grep ':80'
```

This command identifies the process listening on port 80.

The Python HTTP server should appear as the conflicting process.

## 7. Fix the Service

Return to the terminal running the Python server.

Press:

```text
CTRL + C
```

This terminates the temporary server.

Restart Apache:

```bash
sudo systemctl restart apache2
```

Verify:

```bash
sudo systemctl status apache2
```

Expected result:

```text
Active: active (running)
```

Check port 80 again:

```bash
sudo ss -ltnp | grep ':80'
```

Apache should now be listening on port 80.

## 8. Log Management

Additional logging commands:

```bash
sudo journalctl -u apache2

sudo journalctl -u apache2 -n 50

sudo journalctl -u apache2 -f

sudo tail -n 50 /var/log/apache2/error.log

sudo tail -n 50 /var/log/apache2/access.log
```

## 9. Conclusion

This task provided hands-on experience with Linux process monitoring, process termination, system service management, and log analysis.

A port conflict was intentionally introduced to simulate a real-world service failure. The issue was diagnosed using systemctl, journalctl, and ss, and successfully resolved by stopping the conflicting process.