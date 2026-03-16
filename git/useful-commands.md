# git useful commands

Purpose: practical Git references with safe vs dangerous undo clearly separated.

## Inspect state

```bash
# Short status is easier to scan than the full prose output.
git status -sb

# Compact recent history with branch decorations.
git log --oneline --decorate --graph -20

# Show unstaged changes.
git diff

# Show staged changes that are about to be committed.
git diff --staged
```

Usage notes: read `git diff --staged` before every commit. It catches accidental files.

## Branch and sync basics

```bash
# Create and switch to a feature branch.
git switch -c feature/reverse-proxy-cleanup

# List branches with upstream tracking info.
git branch -vv

# Pull only when a fast-forward is possible to avoid surprise merge commits.
git pull --ff-only

# Push the current branch and set upstream on first push.
git push -u origin HEAD
```

Usage notes: `git switch` is clearer than overloading `git checkout` for branch work.

## Stashing

```bash
# Save current work with a label so you remember why it exists later.
git stash push -m 'wip before nginx certbot changes'

# List stashes before popping one into the wrong branch.
git stash list

# Reapply and drop the most recent stash.
git stash pop
```

Usage notes: stash is fine for short interruptions, not for long-term work storage.

## Safe undo

```bash
# Unstage files but keep the local edits.
git restore --staged path/to/file

# Throw away local edits to one file only.
# Be careful: this is destructive for that file.
git restore path/to/file

# Undo the last commit but keep the changes staged for a corrected commit.
git reset --soft HEAD~1

# Undo the last commit and keep the changes unstaged in your working tree.
git reset --mixed HEAD~1

# Revert a pushed commit by creating a new inverse commit.
git revert <commit_sha>
```

Usage notes: once a commit is pushed and others may have pulled it, prefer `git revert`.

## Dangerous undo

```bash
# Reset branch tip and working tree to an older commit.
# This destroys local commits and edits after that point.
git reset --hard <commit_sha>

# Force-push rewritten history to the remote branch.
# Use --force-with-lease instead of plain --force to reduce accidental clobbers.
git push --force-with-lease
```

Usage notes: dangerous undo is fine on personal feature branches and bad on shared branches.
