if (( $+commands[atuin] ))
then
  # Read config.toml from the dotfiles instead of ~/.atuin.
  export ATUIN_CONFIG_DIR="$ZSH/atuin"
  eval "$(atuin init zsh)"
fi
