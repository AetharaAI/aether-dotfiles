# ssh useful commands

Purpose: practical SSH commands for people who manage multiple Linux boxes.

## Routine connections

```bash
# Use the host alias from ~/.ssh/config so you do not keep retyping users/IPs.
ssh miniio

# Connect with an explicit key when you are not using an SSH config yet.
ssh -i ~/.ssh/id_ed25519_prod deploy@app-prod.example.com

# Run one remote command without opening a full interactive shell.
ssh app-prod 'hostname && uptime && df -h /'
```

Usage notes: Prefer host aliases once a machine becomes permanent. It cuts mistakes.

## Port forwarding and tunnels

```bash
# Local port forward: expose a remote service only on your laptop.
# This is the pattern you mentioned for a remote UI like MinIO or LiteLLM.
ssh -L 9001:127.0.0.1:9001 ubuntu@100.83.254.6

# Keep the tunnel open without an interactive shell when the remote command
# itself is not needed.
ssh -N -L 4000:127.0.0.1:4000 litellm-ui

# Forward a remote database to your workstation for admin tasks.
ssh -N -L 5432:127.0.0.1:5432 bastion

# Remote forward: expose a local service to a remote machine.
# Be careful: this can unintentionally publish something sensitive.
ssh -N -R 8080:127.0.0.1:3000 app-prod
```

Usage notes: Prefer `127.0.0.1` on both ends when you only need personal access.

## File copy and sync

```bash
# Copy one file to a remote machine.
scp ./nginx.conf app-prod:/tmp/nginx.conf

# Copy a remote file back locally.
scp app-prod:/var/log/nginx/error.log ./error.log

# Rsync is the better choice for repeated syncs because it is resumable and
# only sends deltas.
rsync -avz --progress ./project/ app-prod:/srv/project/

# Dry-run rsync before touching production paths.
rsync -avzn --delete ./project/ app-prod:/srv/project/
```

Usage notes: Use `--delete` only after you verify the source path is correct.

## Agent forwarding warning

```bash
# Avoid this by default. A compromised remote host can abuse your forwarded
# agent while the session is open.
ssh -A bastion
```

Usage notes: Prefer `ProxyJump` with dedicated keys over agent forwarding.
