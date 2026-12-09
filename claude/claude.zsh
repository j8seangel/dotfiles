# Pick the Claude Code account from the current directory.
#   ~/Workspace/personal/*  -> personal (~/.claude)
#   ~/Workspace/*           -> work     (~/.claude-work)
#   everything else         -> personal (~/.claude), including ~/.dotfiles
# Only covers `claude` launched from a shell; the desktop app and IDE extensions ignore it.
claude() {
  case "$PWD/" in
    "$HOME/Workspace/personal/"*) ;;
    "$HOME/Workspace/"*)
      CLAUDE_CONFIG_DIR="$HOME/.claude-work" command claude "$@"
      return
      ;;
  esac
  env -u CLAUDE_CONFIG_DIR claude "$@"
}
