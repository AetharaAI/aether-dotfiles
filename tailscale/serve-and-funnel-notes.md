# tailscale serve and funnel notes

Purpose: practical notes for private service sharing vs public exposure.

Source note: usage patterns here are based on Tailscale docs reviewed on 2026-03-09, especially the current CLI reference for `tailscale serve`, the Funnel docs, and the Tailscale SSH docs. Tailscale notes that the Serve/Funnel CLI changed in client version 1.52, so older examples on blogs or gists can be misleading.

## When to use what

- Use `tailscale serve` when the service should stay private to your tailnet.
- Use `tailscale funnel` only when you intentionally want internet reachability.
- Use plain SSH local forwarding when you want access only from your current workstation.

## Private service share with `tailscale serve`

```bash
# Share a local web app from port 3000 to other Tailscale devices only.
# Serve requires HTTPS to be enabled for the tailnet.
sudo tailscale serve --bg 3000

# Check the currently configured serve mappings.
tailscale serve status
```

Usage notes: `serve` is good for "other trusted devices need this," not for public internet publishing.

## Public exposure with `tailscale funnel`

```bash
# Publish a local service publicly over Funnel.
# Be careful: this changes the exposure model from private tailnet access to internet access.
sudo tailscale funnel 3000

# Review whether Funnel is active before leaving it enabled by accident.
tailscale funnel status
```

Usage notes: only use Funnel for services you are comfortable exposing to the public internet.

## Tailscale SSH reminders

```bash
# Enable Tailscale SSH on an already-connected node.
sudo tailscale set --ssh

# If you are bringing the node up for the first time, you can also enable it at connect time.
sudo tailscale up --ssh

# Verify the client state after enabling SSH.
tailscale status
```

Usage notes: Tailscale SSH simplifies key distribution, but you still need clear access policy.
