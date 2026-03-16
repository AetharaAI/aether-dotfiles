# docker cleanup cheatsheet

Purpose: safe routine cleanup first, aggressive cleanup second.

## Safe routine cleanup

```bash
# Remove stopped containers that are no longer doing useful work.
docker container prune -f

# Remove dangling image layers left behind by builds and pulls.
docker image prune -f

# Remove unused networks that no container currently needs.
docker network prune -f

# See what space Docker still thinks it is using after cleanup.
docker system df
```

Usage notes: this is the monthly hygiene set for a host you care about.

## More aggressive cleanup

```bash
# Remove all images not used by at least one container.
# This reclaims more disk but forces future pulls/builds to repopulate the cache.
docker image prune -a -f

# Remove unused volumes as well as unused images and networks.
# Be careful: volumes often contain databases, uploads, or model caches.
docker system prune -a --volumes
```

Usage notes: confirm backup posture before pruning volumes on anything important.

## Build cache cleanup

```bash
# Show BuildKit cache usage before deleting it.
docker builder du

# Remove build cache not actively referenced by a build.
docker builder prune -f

# Remove all build cache, even if it may be reused later.
docker builder prune -a -f
```

Usage notes: build cache can quietly consume tens of GB on CI-like boxes.

## Failed container cleanup

```bash
# Review exited containers before deleting them, so you do not throw away evidence.
docker ps -a --filter status=exited

# Remove one noisy failed container after you finish inspecting it.
docker rm my-failed-container
```

Usage notes: if you need logs later, grab them before `docker rm`.
