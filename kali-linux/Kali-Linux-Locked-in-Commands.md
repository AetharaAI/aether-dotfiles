Yep. Here’s the clean **from-now-on operating flow** for your Kali VM, with the commands that matter.

## Where the VM lives

Your Kali VM files live here:

```bash
~/VMs/kali/kali-linux-2025.4-virtualbox-amd64/
```

That is the actual guest machine directory.

## VM name

Your registered VM name is:

```bash
kali-linux-2025.4-virtualbox-amd64
```

That name is what `VBoxManage` uses.

---

# Daily-use commands

## 1) Start Kali from terminal

```bash
VBoxManage startvm "kali-linux-2025.4-virtualbox-amd64"
```

If you want the GUI manager instead:

```bash
virtualbox
```

Then click the VM and hit **Start**.

---

## 2) Power Kali off cleanly from inside Kali

Inside the Kali terminal:

```bash
sudo poweroff
```

Or:

```bash
sudo shutdown -h now
```

That is the preferred way.

---

## 3) Reboot Kali from inside Kali

Inside Kali:

```bash
sudo reboot
```

---

## 4) Force power off from the host

Use this only if the guest freezes or goes stupid:

```bash
VBoxManage controlvm "kali-linux-2025.4-virtualbox-amd64" poweroff
```

That is the VM equivalent of pulling the plug. Useful, not elegant.

---

## 5) Save the VM state

This is like suspend/hibernate for the VM:

```bash
VBoxManage controlvm "kali-linux-2025.4-virtualbox-amd64" savestate
```

This is handy if you want to pause and resume later without a full shutdown.

---

## 6) Resume after saved state

Just start it normally again:

```bash
VBoxManage startvm "kali-linux-2025.4-virtualbox-amd64"
```

VBox will resume from saved state.

---

# Snapshot commands

## List snapshots

```bash
VBoxManage snapshot "kali-linux-2025.4-virtualbox-amd64" list
```

## Take a new snapshot

Do this when the VM is **off** unless you have a reason not to:

```bash
VBoxManage snapshot "kali-linux-2025.4-virtualbox-amd64" take "snapshot-name"
```

Example:

```bash
VBoxManage snapshot "kali-linux-2025.4-virtualbox-amd64" take "pre-usb-passthrough"
```

## Restore a snapshot

Be careful: this rolls the VM back.

First make sure the VM is off:

```bash
VBoxManage controlvm "kali-linux-2025.4-virtualbox-amd64" poweroff 2>/dev/null || true
```

Then restore:

```bash
VBoxManage snapshot "kali-linux-2025.4-virtualbox-amd64" restore "fresh-install-stable"
```

---

# Info / inspection commands

## Show VM info

```bash
VBoxManage showvminfo "kali-linux-2025.4-virtualbox-amd64"
```

## See all registered VMs

```bash
VBoxManage list vms
```

## See running VMs

```bash
VBoxManage list runningvms
```

---

# The settings command you already used

If you ever need to reapply your stable settings:

```bash
VBoxManage modifyvm "kali-linux-2025.4-virtualbox-amd64" \
  --cpus 2 \
  --memory 4096 \
  --vram 64 \
  --graphicscontroller vmsvga \
  --accelerate3d off \
  --audio none \
  --nic1 nat \
  --paravirtprovider default
```

That is your **known-good baseline config** right now.

---

# What to do when something goes wrong

## If the VM black screens or freezes

1. force it off:

   ```bash
   VBoxManage controlvm "kali-linux-2025.4-virtualbox-amd64" poweroff
   ```
2. start it again:

   ```bash
   VBoxManage startvm "kali-linux-2025.4-virtualbox-amd64"
   ```

If it keeps acting possessed, restore your snapshot:

```bash
VBoxManage snapshot "kali-linux-2025.4-virtualbox-amd64" restore "fresh-install-stable"
```

---

# Actual next steps from here

Now that the VM is stable, the order I’d use is this:

## Phase 1: prove Android device access

We do:

* VirtualBox USB support
* USB passthrough
* connect phone/tablet
* test in Kali:

  ```bash
  adb devices
  fastboot devices
  ```

That tells us whether the guest can actually talk to the hardware.

## Phase 2: install fuller Android tooling only if needed

If adb/fastboot alone isn’t enough, then we install:

* Java
* Android command-line tools
* `sdkmanager`
* platform/build tools

## Phase 3: snapshot again

After Android tooling works, take another snapshot like:

```bash
VBoxManage snapshot "kali-linux-2025.4-virtualbox-amd64" take "android-tools-working"
```

That gives you:

* base clean snapshot
* Android-ready snapshot

That’s how you stop reliving pain.

---

# The shortest cheat sheet

## Start

```bash
VBoxManage startvm "kali-linux-2025.4-virtualbox-amd64"
```

## Stop cleanly inside guest

```bash
sudo poweroff
```

## Reboot inside guest

```bash
sudo reboot
```

## Force off from host

```bash
VBoxManage controlvm "kali-linux-2025.4-virtualbox-amd64" poweroff
```

## Save state

```bash
VBoxManage controlvm "kali-linux-2025.4-virtualbox-amd64" savestate
```

## List snapshots

```bash
VBoxManage snapshot "kali-linux-2025.4-virtualbox-amd64" list
```

## Restore stable snapshot

```bash
VBoxManage snapshot "kali-linux-2025.4-virtualbox-amd64" restore "fresh-install-stable"
```

---

# My recommendation for the immediate next move

Before anything else, run this on the host once:

```bash
VBoxManage snapshot "kali-linux-2025.4-virtualbox-amd64" list
```

Just confirm the snapshot exists, then we go straight into **USB passthrough setup for your Android device**.

