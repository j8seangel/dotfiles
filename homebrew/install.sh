#!/bin/sh
#
# Homebrew
#
# Installs Homebrew if missing, then everything listed in homebrew/Brewfile.

if ! command -v brew >/dev/null 2>&1
then
  echo "  Installing Homebrew for you."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

BREWFILE="$(dirname "$0")/Brewfile"

# Homebrew refuses formulae from non-official taps until they are trusted.
grep -E '^tap ' "$BREWFILE" | cut -d'"' -f2 | xargs brew trust

echo "  Installing Brewfile packages."
brew bundle --file="$BREWFILE"
