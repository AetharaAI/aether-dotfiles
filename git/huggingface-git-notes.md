# huggingface git notes

Purpose: reminders for working with Hugging Face repos and Spaces through Git.

## Clone and auth basics

```bash
# Clone a model, dataset, or Space repo over HTTPS.
git clone https://huggingface.co/spaces/your-user/your-space

# Configure a credential helper so you are not retyping tokens constantly.
git config --global credential.helper store

# When prompted for HTTPS auth, use your Hugging Face username and a token,
# not your normal account password.
```

Usage notes: keep the token scoped to only what the workflow needs.

## Routine workflow

```bash
# Review current files and branch state before editing a Space.
git status -sb

# Commit app/config changes with a clear deploy-oriented message.
git add .
git commit -m 'Update LiteLLM proxy config and nginx notes'

# Push to trigger the Space rebuild/deploy.
git push
```

Usage notes: a `git push` is often the deploy trigger for Spaces, so treat it like a deployment.

## Large files and caution points

```bash
# Check whether the repo expects large files before shoving model weights into normal Git history.
git lfs ls-files

# Pull the latest remote changes before editing a Space from another machine.
git pull --ff-only
```

Usage notes: large assets usually belong in Git LFS or external object storage, not normal blobs.

## Operational reminders

```bash
# Show the remote URL so you confirm you are editing the intended Space/model repo.
git remote -v

# Tag an important deployment state so you can get back to it quickly later.
git tag -a before-major-ui-change -m 'Known-good state before dashboard update'
```

Usage notes: if a Space build breaks, the fastest recovery is often reverting and pushing again.
