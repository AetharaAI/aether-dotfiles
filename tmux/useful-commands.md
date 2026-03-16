# tmux useful commands

Purpose: quick-reference for the tmux workflow you actually use under load.

## Session management

```bash
# Start a named session for a specific app or customer environment.
tmux new -s ops

# Attach to a named session from a second terminal or after reconnecting.
tmux attach -t ops

# List sessions so you can reattach the right one instead of guessing.
tmux ls

# Kill a dead session after the work is done.
tmux kill-session -t ops
```

Usage notes: Keep one session per project or incident. This reduces pane sprawl.

## Window and pane basics

```text
# Prefix is Ctrl-a in this repo's .tmux.conf.
Ctrl-a c       Create a new window
Ctrl-a ,       Rename current window
Ctrl-a |       Split vertically in the same working directory
Ctrl-a -       Split horizontally in the same working directory
Ctrl-a h/j/k/l Move between panes
Ctrl-a x       Kill current pane
Ctrl-a d       Detach without killing the session
```

Usage notes: Rename windows after the thing they do, not after the shell you started.

## Routine operator pattern

```bash
# Window 1: editor or shell for the app repo.
# Window 2: logs or journal tail.
# Window 3: network or curl tests.
# Window 4: remote shell into another host.
tmux new -s api-prod
```

Usage notes: This layout is boring on purpose. Boring layouts are faster to recover.
