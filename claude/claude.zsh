# Pick the Claude Code account from the current directory (rules in bin/claude-account).
# VS Code uses the same script through `claudeCode.claudeProcessWrapper`.
# The desktop app ignores both.
claude() {
  "$HOME/.dotfiles/bin/claude-account" "$(whence -p claude)" "$@"
}
