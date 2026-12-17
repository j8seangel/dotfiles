# Pick the Claude Code account from the current directory (rules in bin/claude-account).
# Terminal only. VS Code picks the account from `claudeCode.environmentVariables`
# in each personal repo's .vscode/settings.json. The desktop app ignores both.
claude() {
  "$HOME/.dotfiles/bin/claude-account" "$(whence -p claude)" "$@"
}
