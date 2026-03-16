# git-aliases.zsh
# Purpose: Shortcuts for the Git commands that matter during real work.
# Usage: source from ~/.zshrc.

alias gs='git status -sb'
alias ga='git add'
alias gaa='git add -A'
alias gc='git commit'
alias gca='git commit --amend'
alias gl='git log --oneline --decorate --graph -20'
alias gd='git diff'
alias gds='git diff --staged'
alias gco='git checkout'
alias gsw='git switch'
alias gcb='git switch -c'
alias gb='git branch -vv'
alias gp='git pull --ff-only'
alias gpush='git push'
alias gst='git stash push'
alias gstp='git stash pop'

gundo() {
  # Safe undo for the most recent commit while keeping your work staged.
  git reset --soft HEAD~1
}

gunstage() {
  # Remove files from the index without discarding the local edits.
  git restore --staged "$@"
}

gdiscard() {
  # Destructive: throws away local edits in the working tree for given paths.
  # Use only when you are sure you do not want the current modifications.
  git restore "$@"
}

gcleanup() {
  # Remove local branches already merged into the current branch.
  git branch --merged | grep -vE '^\*|main|master|develop|dev$' | xargs -r git branch -d
}
