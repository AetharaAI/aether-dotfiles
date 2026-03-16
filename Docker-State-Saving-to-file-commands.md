## Pre reboot state saving Version 1:

TS=$(date +"%Y-%m-%d_%H-%M-%S"); OUT="pre-reboot-state_${HOSTNAME}_${TS}.log"; {
  echo "===== HOST ====="
  hostname
  echo

  echo "===== TIME ====="
  date
  echo

  echo "===== DOCKER PS -A ====="
  docker ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'
  echo

  echo "===== DOCKER RESTART POLICIES ====="
  docker inspect $(docker ps -q) --format '{{.Name}} -> restart={{.HostConfig.RestartPolicy.Name}}'
  echo

  echo "===== NVIDIA-SMI ====="
  nvidia-smi
  echo
} | tee "$OUT"

echo "Saved to $OUT"


## Version 2

TS=$(date +"%Y-%m-%d_%H-%M-%S"); OUT="pre-reboot-state_${HOSTNAME}_${TS}.log"; {
  echo "===== HOST ====="
  hostname
  echo

  echo "===== TIME ====="
  date
  echo

  echo "===== DOCKER PS -A ====="
  docker ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'
  echo

  echo "===== DOCKER RESTART POLICIES ====="
  RUNNING_CONTAINERS=$(docker ps -q)
  if [ -n "$RUNNING_CONTAINERS" ]; then
    docker inspect $RUNNING_CONTAINERS --format '{{.Name}} -> restart={{.HostConfig.RestartPolicy.Name}}'
  else
    echo "No running containers."
  fi
  echo

  echo "===== NVIDIA-SMI ====="
  nvidia-smi
  echo
} | tee "$OUT"

echo "Saved to $OUT"

## docker compose ps:

TS=$(date +"%Y-%m-%d_%H-%M-%S"); OUT="compose-ps_${HOSTNAME}_${TS}.log"; docker compose ps | tee "$OUT"; echo "Saved to $OUT"

# Better compose snashop version:

TS=$(date +"%Y-%m-%d_%H-%M-%S"); OUT="compose-state_${HOSTNAME}_${TS}.log"; {
  echo "===== PWD ====="
  pwd
  echo

  echo "===== TIME ====="
  date
  echo

  echo "===== DOCKER COMPOSE PS ====="
  docker compose ps
  echo
} | tee "$OUT"

echo "Saved to $OUT"

## Grown up version:

mkdir -p ~/state-snapshots
TS=$(date +"%Y-%m-%d_%H-%M-%S")
OUT1="$HOME/state-snapshots/pre-reboot-state_${HOSTNAME}_${TS}.log"
OUT2="$HOME/state-snapshots/compose-state_${HOSTNAME}_${TS}.log"

{
  echo "===== HOST ====="
  hostname
  echo
  echo "===== TIME ====="
  date
  echo
  echo "===== DOCKER PS -A ====="
  docker ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'
  echo
  echo "===== DOCKER RESTART POLICIES ====="
  RUNNING_CONTAINERS=$(docker ps -q)
  if [ -n "$RUNNING_CONTAINERS" ]; then
    docker inspect $RUNNING_CONTAINERS --format '{{.Name}} -> restart={{.HostConfig.RestartPolicy.Name}}'
  else
    echo "No running containers."
  fi
  echo
  echo "===== NVIDIA-SMI ====="
  nvidia-smi
  echo
} | tee "$OUT1"

{
  echo "===== PWD ====="
  pwd
  echo
  echo "===== TIME ====="
  date
  echo
  echo "===== DOCKER COMPOSE PS ====="
  docker compose ps
  echo
} | tee "$OUT2"

echo "Saved:"
echo "  $OUT1"
echo "  $OUT2"

## Best move: make them functions, not raw one-liners:

save_box_state() {
  mkdir -p ~/state-snapshots
  local ts out
  ts=$(date +"%Y-%m-%d_%H-%M-%S")
  out="$HOME/state-snapshots/pre-reboot-state_${HOSTNAME}_${ts}.log"

  {
    echo "===== HOST ====="
    hostname
    echo
    echo "===== TIME ====="
    date
    echo
    echo "===== PWD ====="
    pwd
    echo
    echo "===== DOCKER PS -A ====="
    docker ps -a --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'
    echo
    echo "===== DOCKER RESTART POLICIES ====="
    local running
    running=$(docker ps -q)
    if [ -n "$running" ]; then
      docker inspect $running --format '{{.Name}} -> restart={{.HostConfig.RestartPolicy.Name}}'
    else
      echo "No running containers."
    fi
    echo
    echo "===== NVIDIA-SMI ====="
    nvidia-smi
    echo
  } | tee "$out"

  echo "Saved to $out"
}

save_compose_state() {
  mkdir -p ~/state-snapshots
  local ts out
  ts=$(date +"%Y-%m-%d_%H-%M-%S")
  out="$HOME/state-snapshots/compose-state_${HOSTNAME}_${ts}.log"

  {
    echo "===== HOST ====="
    hostname
    echo
    echo "===== TIME ====="
    date
    echo
    echo "===== PWD ====="
    pwd
    echo
    echo "===== DOCKER COMPOSE PS ====="
    docker compose ps
    echo
  } | tee "$out"

  echo "Saved to $out"
}

## Then you just run:

save_box_state
save_compose_state
