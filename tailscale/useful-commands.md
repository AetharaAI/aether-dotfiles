# tailscale useful commands

Purpose: day-to-day Tailscale commands for homelab and infra access.

## Node status and connectivity

```bash
# Show your node list, addresses, and reachability.
tailscale status

# Show the current device's Tailscale IPs and DNS name.
tailscale ip -4
tailscale ip -6

# Ping another node over the tailnet to verify path and latency.
tailscale ping miniio
```

Usage notes: use Tailscale names where possible instead of memorizing tailnet IPs.

## Login and daemon control

```bash
# Bring the node up and open the auth flow.
sudo tailscale up

# Restart the daemon when the client state looks stale.
sudo systemctl restart tailscaled

# Check daemon logs during troubleshooting.
journalctl -u tailscaled -n 200 --no-pager
```

Usage notes: after config changes, verify with `tailscale status` instead of assuming.

## SSH and service access

```bash
# SSH over Tailscale to another node by its MagicDNS name or alias.
ssh ubuntu@miniio

# Reach a private HTTP service over the tailnet without exposing it publicly.
curl -I http://miniio:9001
```

Usage notes: Tailscale access and SSH tunnels complement each other; they do not replace different trust boundaries.
