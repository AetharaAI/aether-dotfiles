# log and port cheatsheet

Purpose: fast references for listeners, bound ports, logs, and failed services.

## What process is using a port?

```bash
# Show listeners bound to a specific port with process names.
sudo ss -lntup '( sport = :9001 )'

# Cross-check with lsof for PID, command, and exact file descriptor details.
sudo lsof -iTCP:9001 -sTCP:LISTEN -P -n
```

Usage notes: `ss` is better for sockets; `lsof` is better for process detail.

## General listener and connection checks

```bash
# Show all listening sockets.
sudo ss -lntup

# Show established connections as well, useful for active traffic debugging.
sudo ss -antup

# Check whether a local HTTP endpoint actually answers.
curl -I http://127.0.0.1:8080
```

Usage notes: always test the local service directly before blaming nginx or SSH tunnels.

## systemctl and journalctl quick set

```bash
# List failed services.
systemctl --failed

# Follow one service's logs.
journalctl -fu myapp

# Show errors from the current boot only.
journalctl -p err -b --no-pager
```

Usage notes: `journalctl -b` is valuable when the issue started after reboot.

## Disk, memory, swap, and inode checks

```bash
# Filesystem capacity.
df -hT

# Inode exhaustion check.
df -ih

# Memory and swap view.
free -h
swapon --show
```

Usage notes: these four commands answer a large share of "host feels bad" questions.
