#!/bin/bash
#
# Node
#
# fnm itself comes from homebrew/Brewfile. This installs the latest LTS Node
# when fnm has no default version yet (the first install becomes the default).
# Not --latest: fnm 1.39 resolves it to a v27 alpha.

if ! command -v fnm >/dev/null 2>&1
then
  echo "  fnm not found; run homebrew/install.sh first." >&2
  exit 1
fi

if ! fnm default >/dev/null 2>&1
then
  echo "  Installing latest LTS node version."
  fnm install --lts
fi

exit 0
