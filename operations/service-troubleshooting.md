# service troubleshooting

Purpose: direct systemd triage flow for broken services.

## Check service state

```bash
# See a concise status summary with the most recent logs inline.
systemctl status nginx --no-pager -l

# List failed units system-wide so you do not miss collateral damage.
systemctl --failed

# Verify whether a service is enabled at boot.
systemctl is-enabled nginx
```

Usage notes: `systemctl status` often tells you enough to avoid guessing.

## Journal triage

```bash
# Show only the last 200 log lines for one service.
journalctl -u nginx -n 200 --no-pager

# Follow logs live during a restart or deployment.
journalctl -fu nginx

# Restrict to the current boot when older noise is distracting.
journalctl -u nginx -b --no-pager
```

Usage notes: current-boot logs are especially useful right after a reboot failure.

## Restart and verify

```bash
# Restart the service after config or environment changes.
sudo systemctl restart nginx

# Immediately re-check whether it stayed up.
systemctl status nginx --no-pager -l

# If the service depends on ports, confirm the listener appeared.
sudo ss -lntup | grep ':80\|:443'
```

Usage notes: always verify the listener after a "successful" restart.

## Common failure pattern checks

```bash
# Validate nginx config before restart so syntax errors do not cause avoidable downtime.
sudo nginx -t

# Show the environment a systemd service sees if the app depends on env files.
systemctl show myapp --property=Environment --no-pager

# Check the unit definition and drop-ins when overrides might be involved.
systemctl cat myapp
```

Usage notes: config tests and `systemctl cat` save time when overrides differ across hosts.
