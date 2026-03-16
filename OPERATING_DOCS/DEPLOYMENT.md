# DEPLOYMENT

## What deployment means here

This repo is not deployed as one service.

Deployment here means:
- sourcing shell helpers on operator machines
- copying or symlinking configs into the right home/system paths
- using the markdown runbooks as the operational source for access and troubleshooting

## Routine usage

- source `zsh/*.zsh` from your shell config
- link `tmux/.tmux.conf` into `~/.tmux.conf`
- adapt `ssh/config.template` into `~/.ssh/config`
- copy/bootstrap scripts onto the target host class and run them with care
- adapt nginx, LiteLLM, and Tailscale examples into their owning repos/hosts

## Important boundary

The real service deployment instructions for Voice Studio, model nodes, and telephony stacks belong in their owning repos.

This repo should store the access/runbook layer, not pretend to be the runtime owner.
