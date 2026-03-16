# system inspection

Purpose: quick commands for a broad Linux health check.

## CPU, memory, and load

```bash
# Uptime shows load averages and how long the host has been running.
uptime

# Memory and swap usage in a readable format.
free -h
swapon --show

# Top memory consumers.
ps aux --sort=-%mem | head -n 20

# Top CPU consumers.
ps aux --sort=-%cpu | head -n 20
```

Usage notes: high load with low CPU usage often points to IO wait or blocked processes.

## Disk and inode pressure

```bash
# Filesystem usage with type information.
df -hT

# Inode usage matters when disk is "not full" but writes still fail.
df -ih

# Largest top-level directories under root filesystem.
sudo du -xhd1 / | sort -h
```

Usage notes: check inodes whenever a service says "no space left on device" unexpectedly.

## Network and port inspection

```bash
# Show listening TCP/UDP sockets with process info.
sudo ss -lntup

# Show all established connections when debugging unexpected egress or ingress.
sudo ss -antup

# Older but still useful per-process socket view.
sudo lsof -i -P -n
```

Usage notes: `ss` is the first tool; `lsof` is the confirmation tool.

## Hardware and kernel signals

```bash
# Recent kernel messages are the first place to look for OOMs, IO errors, or driver problems.
dmesg -T | tail -n 100

# Sensor data helps spot thermal throttling or failed fans on physical boxes.
sensors
```

Usage notes: on minimal servers, `lm-sensors` may need to be installed first.
