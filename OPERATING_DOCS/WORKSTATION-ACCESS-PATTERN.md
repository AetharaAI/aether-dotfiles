# Workstation Access Pattern

## Purpose
Define the current operator workstation and node-access pattern for day-to-day AetherPro work.

## Current Workstations

### Main Ubuntu Workstation
Primary operator machine for:
- development
- repo work
- documentation
- shell work
- general infrastructure control

### Windows Sidecar Workstation
Secondary operator machine preserved for:
- browser and session access that should not be disturbed
- additional terminal capacity
- VM access over Tailscale and SSH
- node monitoring and supervision during live work

This machine is no longer a dormant asset.

It is now approved operator infrastructure.

## Access Doctrine

### Connectivity Layer
Tailscale is the private connectivity layer between operator machines and VM nodes.

Use it for:
- private node reachability
- internal operator access
- avoiding dependence on public SSH exposure for routine work

### Authentication Layer
SSH keys are the trust credentials.

Rule:
- Tailscale provides the path.
- SSH keys provide client trust.

Being on the tailnet does not grant SSH access by itself.

The client public key must still be installed on the target node.

## Approved Pattern

### Windows to VM Fleet
Active and intentional.

The Windows sidecar has its own SSH keypair and its public key has been added to the target Ubuntu VM nodes.

This makes the Windows sidecar a valid operator console for:
- terminal access
- VM monitoring
- parallel supervision
- agent oversight during live work

### Ubuntu to Windows
Not required right now.

RustDesk is the preferred desktop-control path into the Windows sidecar when needed.

Add Ubuntu-to-Windows SSH only if a real automation or headless administration need appears later.

## Preservation Rule
Do not wipe or casually disturb the Windows install.

Reason:
- it preserves browser and session access to legacy accounts
- it preserves an environment that is already working
- it adds operator capacity without forcing session migration

Treat it as a preserved-access workstation with added operator utility.

## Operational Intent
This pattern exists to:
- extend operator visibility
- add a second trusted terminal surface
- increase supervision capacity during active work
- preserve legacy browser/session state
- extract real value from already-owned hardware without destabilizing the environment

## Practical Rule
- Use the Ubuntu workstation as the primary control surface.
- Use the Windows sidecar as a secondary operator console.
- Use Tailscale for private node reachability.
- Use SSH keys for node trust.
- Use RustDesk for desktop control of Windows when needed.

## Follow-Up Improvements
Useful later, but not required for the current pattern:
- consistent SSH config aliases across workstations
- cleaner node naming and host alias discipline
- a short per-workstation access checklist
