# ssh tunnels

Purpose: copy-pasteable tunnel patterns for local-only access to remote UIs and APIs.

## Local forward for private web UIs

```bash
# Expose the remote MinIO console on your local machine at http://127.0.0.1:9001.
# This matches the pattern you mentioned and keeps the service private.
ssh -L 9001:127.0.0.1:9001 ubuntu@100.83.254.6

# LiteLLM UI or dashboard access uses the same pattern with the proxy port.
ssh -L 4000:127.0.0.1:4000 ubuntu@100.83.254.6

# Add -N when you do not need a remote shell.
ssh -N -L 4000:127.0.0.1:4000 ubuntu@100.83.254.6
```

Usage notes: browse to `http://127.0.0.1:<local-port>` on your workstation after the tunnel opens.

## Tunnel through SSH config aliases

```bash
# Define the host once in ~/.ssh/config, then reuse the alias.
ssh -N -L 9001:127.0.0.1:9001 miniio

# Multiple forwards can ride one SSH connection.
ssh -N \
  -L 9001:127.0.0.1:9001 \
  -L 4000:127.0.0.1:4000 \
  miniio
```

Usage notes: aliases reduce copy/paste mistakes when you bounce between many boxes.

## Reverse and remote access caution

```bash
# Remote forward: makes a local service reachable from the remote side.
# Be careful, because this can widen exposure if the remote host is shared.
ssh -N -R 8080:127.0.0.1:3000 ubuntu@100.83.254.6
```

Usage notes: use local forwards by default; reach for remote forwards only with a clear reason.

## Troubleshooting the tunnel

```bash
# Verify your local port is listening after the tunnel starts.
ss -lnt | grep ':4000\|:9001'

# Test the remote endpoint from the remote box if the UI still does not load.
ssh ubuntu@100.83.254.6 'curl -I http://127.0.0.1:4000'

# Add verbose SSH output when the tunnel itself seems broken.
ssh -v -N -L 4000:127.0.0.1:4000 ubuntu@100.83.254.6
```

Usage notes: separate "SSH tunnel failed" from "remote service failed" before changing anything.
