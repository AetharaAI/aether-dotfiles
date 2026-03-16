# docker useful commands

Purpose: repeatable Docker and Compose commands worth keeping close.

## Running containers and status

```bash
# Show running containers with the fields that matter during triage.
docker ps --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'

# Show all containers, including failed or exited ones.
docker ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.RunningFor}}'

# Filter for containers that exited and may need investigation.
docker ps -a --filter status=exited
```

Usage notes: `docker ps -a` is the fastest way to catch crash-looped or one-shot containers.

## Logs and exec

```bash
# Follow the last 200 lines of logs for one container.
docker logs --tail 200 -f my-container

# Show timestamps when you need to line logs up with nginx/journal timestamps.
docker logs --tail 200 --timestamps my-container

# Open a shell in a container. Try bash first, then fall back to sh.
docker exec -it my-container sh -lc 'command -v bash >/dev/null && exec bash || exec sh'

# Run one command inside the container without staying attached.
docker exec my-container env | sort
```

Usage notes: prefer `docker exec` for inspection; avoid modifying long-lived containers by hand unless you are debugging.

## Compose workflows

```bash
# Start the stack in the background after config changes or reboots.
docker compose up -d

# Restart only the services defined in the current compose file.
docker compose restart

# See whether the compose services are healthy or repeatedly restarting.
docker compose ps

# Pull newer images before a controlled restart.
docker compose pull

# Stream logs across the whole stack when chasing startup ordering issues.
docker compose logs --tail 200 -f
```

Usage notes: run these in the directory that holds the target `compose.yaml`.

## Inspect, images, volumes, and networks

```bash
# Print the full low-level container config for port, mount, env, and health details.
docker inspect my-container

# List images with size so you can spot heavyweight leftovers.
docker images --format 'table {{.Repository}}\t{{.Tag}}\t{{.Size}}\t{{.CreatedSince}}'

# List named volumes because data often survives after containers are removed.
docker volume ls

# Inspect one volume to find where it lives on disk.
docker volume inspect my-volume

# List networks to verify whether services share the same network namespace.
docker network ls

# Inspect a network to see attached containers and IP addresses.
docker network inspect my-network
```

Usage notes: `docker inspect` is the truth source when Compose output looks too friendly.
