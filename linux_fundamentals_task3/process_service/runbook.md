# Runbook: Apache2 Service Failure Due to Port Conflict

## 1. Purpose

This runbook documents the procedure for diagnosing and resolving an Apache2 service startup failure caused by another process occupying port 80.

## 2. System Information

| Parameter | Value |
|---|---|
| Operating System | Ubuntu Linux |
| Service | Apache2 |
| Service Port | 80 |
| Failure Type | Port Conflict |
| Diagnostic Tools | systemctl, journalctl, ss, ps, kill |

## 3. Problem Description

Apache2 failed to start because another process was already listening on TCP port 80.

## 4. Failure Simulation

Start a temporary Python HTTP server:

```bash
sudo python3 -m http.server 80 --bind 0.0.0.0
```

Open another terminal and run:

```bash
sudo systemctl start apache2
```

Expected result: Apache2 fails to start because port 80 is already occupied.

## 5. Diagnosis Procedure

### Step 1: Check Service Status

```bash
sudo systemctl status apache2
```

Purpose: Determine whether Apache2 is running or failed.

### Step 2: Inspect Service Logs

```bash
sudo journalctl -u apache2 -n 50 --no-pager
```

Purpose: Identify errors related to Apache startup.

### Step 3: Inspect Port Usage

```bash
sudo ss -ltnp | grep ':80'
```

Purpose: Identify the process listening on port 80.

### Step 4: Inspect the Process

```bash
ps aux | grep '[p]ython3'
```

Purpose: Find the Python HTTP server process.

## 6. Root Cause

The Python HTTP server was already listening on port 80.

Apache2 could not bind to the same address and port, resulting in a service startup failure.

## 7. Resolution Procedure

Stop the temporary Python server by pressing CTRL+C in the terminal where it is running.

Alternatively, identify its PID and stop it:

```bash
pgrep -af 'http.server 80'
```

After confirming the correct PID:

```bash
sudo kill PID
```

Restart Apache:

```bash
sudo systemctl restart apache2
```

## 8. Verification

Check service status:

```bash
sudo systemctl status apache2
```

Check port usage:

```bash
sudo ss -ltnp | grep ':80'
```

Expected result:

Apache2 should be active and listening on port 80.

## 9. Final Result

| Check | Expected Result |
|---|---|
| Apache service status | Active (running) |
| Port 80 | Listening |
| Port conflict | Resolved |
| Service restart | Successful |

## 10. Conclusion

The Apache2 service failure was successfully reproduced, investigated, and resolved.

The issue was caused by a port conflict with a temporary Python HTTP server. Using systemctl, journalctl, ss, ps, and kill, the conflicting process was identified and stopped, allowing Apache2 to start successfully.