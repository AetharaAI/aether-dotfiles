# Mic Recovery Runbook — Ubuntu / PipeWire / WirePlumber

## Issue
After a reboot or long uptime, the microphone appears broken even though the machine is otherwise running normally.

## Typical Symptoms
- Browser mic button asks for permission but does not actually start recording
- Chrome mic button shuts off immediately
- Firefox appears to allow the mic but capture does not work
- Ubuntu may show **“System program problem detected”** after boot
- `pactl list short sources` may only show the monitor source at first, or the mic source may exist but not work correctly
- `wpctl status` may show the input source but apps still behave inconsistently

## Root Cause
This was a **user-session audio stack state problem** after reboot/login.

The hardware mic was not dead.
ALSA saw the capture device, PipeWire saw the device, but the PipeWire / WirePlumber / browser capture state got wedged after restart.

Contributing factors observed:
- stale WirePlumber state
- PipeWire session startup weirdness after reboot
- PulseAudio legacy units previously enabled in a PipeWire-based setup
- browser capture state getting stuck after the audio graph came up badly

## Confirmed Working State
The issue was resolved once the user audio services were reset cleanly and stale state was cleared.

Healthy indicators after fix:
- `alsa_input.pci-0000_06_00.6.analog-stereo` present
- Source unmuted
- Active Port: `analog-input-internal-mic`
- Browser/app able to capture audio again

---

# Fast Recovery Procedure
Run these commands exactly:

```bash
pkill -f firefox
pkill -f chrome
pkill -f chromium
systemctl --user stop wireplumber pipewire pipewire-pulse
killall wireplumber pipewire pipewire-pulse pulseaudio 2>/dev/null
rm -rf ~/.local/state/wireplumber
systemctl --user start pipewire pipewire-pulse wireplumber
sleep 3
pactl list short sources
wpctl status
```

## Expected Result
You should see a real input source again, typically:

```bash
alsa_input.pci-0000_06_00.6.analog-stereo
```

If that source appears, test the mic again in the browser or app.

---

# One-Line Alias for Future Recovery
Add this to `~/.zshrc`:

```bash
alias fixmic='pkill -f firefox; pkill -f chrome; pkill -f chromium; systemctl --user stop wireplumber pipewire pipewire-pulse; killall wireplumber pipewire pipewire-pulse pulseaudio 2>/dev/null; rm -rf ~/.local/state/wireplumber; systemctl --user start pipewire pipewire-pulse wireplumber; sleep 3; pactl list short sources; wpctl status'
```

Then reload your shell:

```bash
source ~/.zshrc
```

After that, if the issue returns, just run:

```bash
fixmic
```

---

# Validation Commands
Use these to confirm whether the audio stack is healthy.

## Show live sources
```bash
pactl list short sources
```

## Show PipeWire / WirePlumber graph status
```bash
wpctl status
```

## Show full source details
```bash
pactl list sources
```

## Show what is currently attached to mic capture
```bash
pactl list short source-outputs
```

## Show who owns audio devices
```bash
fuser -v /dev/snd/*
```

---

# Permanent Hardening Already Applied
These legacy PulseAudio units were disabled/masked so they stop interfering with PipeWire:

```bash
systemctl --user disable --now pulseaudio.service pulseaudio.socket
systemctl --user mask pulseaudio.service pulseaudio.socket
```

This is part of why the reboot behavior improved.

---

# Optional Extra Cleanup / Stability
Install Bluetooth SPA support so WirePlumber does not complain about missing BlueZ pieces during startup:

```bash
sudo apt install -y libspa-0.2-bluetooth
```

This was not the main fix, but it reduces side-noise in the audio stack.

---

# If the Mic Still Fails After `fixmic`
Run these checks:

```bash
pactl list short sources
wpctl status
pactl list short source-outputs
pactl list sources
```

Then verify in GNOME Settings:
- **Input Device** is set to **Internal Microphone**
- input is not muted
- level is reasonable

Also fully close and reopen the browser before retesting.

---

# Final Practical Summary
If reboot breaks the mic again, do not waste time guessing.
Use `fixmic` first.

This issue was not a dead microphone.
It was a messed-up user audio session after restart.

That is annoying, but fixable — and now repeatable.

