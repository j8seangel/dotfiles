# fnm (Node version manager). --use-on-cd switches Node when entering a
# directory with .nvmrc or .node-version; recursive looks in parent dirs too,
# like nvm did.
if (( $+commands[fnm] ))
then
  eval "$(fnm env --use-on-cd --version-file-strategy=recursive --shell zsh)"
fi
