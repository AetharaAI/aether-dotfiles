# audio troubleshooting

Purpose: first-response commands for Linux audio, microphone, PipeWire, and PulseAudio compatibility issues.

## Check devices and default sinks/sources

```bash
# List audio hardware the kernel sees.
aplay -l
arecord -l

# List PipeWire/PulseAudio sinks and sources from the user session.
pactl list short sinks
pactl list short sources

# Show which sink/source is currently default.
pactl info | grep 'Default Sink\|Default Source'
```

Usage notes: if hardware is missing from `aplay`/`arecord`, start at the kernel/driver layer.

## Inspect user audio services

```bash
# Check the user-scoped PipeWire stack status.
systemctl --user status pipewire pipewire-pulse wireplumber --no-pager -l

# Show recent user-session logs for PipeWire.
journalctl --user -u pipewire -u pipewire-pulse -u wireplumber -n 200 --no-pager
```

Usage notes: PipeWire failures often live in `--user` units, not system-wide services.

## Restart the user audio stack

```bash
# Restart the core PipeWire services in the current user session.
systemctl --user restart pipewire pipewire-pulse wireplumber

# Re-check status after restart.
systemctl --user status pipewire pipewire-pulse wireplumber --no-pager -l
```

Usage notes: this is the normal fix for "mic disappeared" or "audio died after suspend".

## PulseAudio compatibility checks

```bash
# Confirm the PulseAudio compatibility layer is responding.
pactl info

# If an app still expects pulseaudio tooling, this verifies the compatibility socket path.
echo "${XDG_RUNTIME_DIR}/pulse/native"
```

Usage notes: modern Ubuntu desktop audio is usually PipeWire plus `pipewire-pulse`, not the old standalone PulseAudio daemon.

## Quick microphone triage

```bash
# Record a short sample from the default input.
arecord -f cd -d 5 /tmp/mic-test.wav

# Play it back through the default output.
aplay /tmp/mic-test.wav

# Watch input levels live if `pw-top` is installed.
pw-top
```

Usage notes: a short loopback test is faster than debugging an app before you know the stack works.
