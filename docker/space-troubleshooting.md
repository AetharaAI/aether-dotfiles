# docker space troubleshooting

Purpose: answer "what is using space?" before you start deleting things.

## Top-level Docker disk view

```bash
# Show aggregate usage for images, containers, local volumes, and build cache.
docker system df

# Show verbose per-object usage so you can see which image or cache is large.
docker system df -v
```

Usage notes: start here before touching volumes or deleting multi-GB images.

## Host paths that commonly fill up

```bash
# Check the Docker root itself for overall size.
sudo du -sh /var/lib/docker

# See which Docker subdirectories are heavy.
sudo du -h --max-depth=1 /var/lib/docker | sort -h

# Check container log sizes because json-file logs can grow quietly.
sudo find /var/lib/docker/containers -name '*-json.log' -printf '%s %p\n' | sort -n | tail -20
```

Usage notes: huge container logs usually indicate missing app log rotation or noisy error loops.

## Volumes and bind mounts

```bash
# List volumes so you know what data sets exist.
docker volume ls

# Inspect the mountpoint for one named volume.
docker volume inspect my-volume

# If a service uses bind mounts, inspect the container to see the host paths.
docker inspect my-container | jq '.[0].Mounts'
```

Usage notes: prune commands do not help when the real disk usage is in a bind-mounted host directory.

## Fast triage pattern

```bash
# 1. Start broad and verify whether Docker is the actual problem.
df -h /

# 2. Check Docker's own accounting.
docker system df -v

# 3. Drill into on-disk paths only after the accounting points you there.
sudo du -h --max-depth=1 /var/lib/docker | sort -h
```

Usage notes: disk incidents get worse when you delete before you measure.
