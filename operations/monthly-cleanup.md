# monthly cleanup

Purpose: routine system hygiene without jumping straight to destructive cleanup.

## Safe routine cleanup

```bash
# Refresh package metadata and install normal security/bugfix updates.
sudo apt update
sudo apt upgrade -y

# Remove packages that were auto-installed and are no longer needed.
sudo apt autoremove -y

# Remove old downloaded package files from the apt cache.
sudo apt clean

# Check current root filesystem usage before and after cleanup.
df -h /
```

Usage notes: this is the default "every few weeks" pass on Ubuntu boxes.

## Journal and temp cleanup

```bash
# See how much space systemd journals are currently using.
journalctl --disk-usage

# Keep only the last 14 days of journal entries.
# This is usually safer than shrinking to a byte cap when you want recent history.
sudo journalctl --vacuum-time=14d

# Clean stale temporary files according to systemd-tmpfiles rules.
sudo systemd-tmpfiles --clean
```

Usage notes: journal cleanup is low risk compared with blindly deleting under `/var/log`.

## Docker cleanup

```bash
# Remove stopped containers, dangling images, and unused networks.
docker container prune -f
docker image prune -f
docker network prune -f

# Inspect Docker usage after the safe cleanup set.
docker system df
```

Usage notes: only use volume pruning after you confirm the data is disposable.

## More aggressive cleanup

```bash
# Drop all unused images and volumes.
# Be careful: this can delete data caches and named volumes you forgot were important.
docker system prune -a --volumes

# Shrink journals by size instead of time when disk pressure is urgent.
sudo journalctl --vacuum-size=500M

# Find large files under /var to catch logs, caches, or dumps.
sudo find /var -xdev -type f -size +500M -ls | sort -k7 -n
```

Usage notes: do the measurement commands first; aggressive cleanup is easier to regret than to undo.
