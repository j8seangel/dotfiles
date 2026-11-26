#!/bin/bash
#
# Node
#
# fnm itself comes from homebrew/Brewfile. This installs the latest LTS Node
# when fnm has no default version yet (the first install becomes the default).
# Not --latest: fnm 1.39 resolves it to a v27 alpha.

command -v fnm >/dev/null 2>&1 || exit 0

if ! fnm default >/dev/null 2>&1
then
  echo "  Installing latest LTS node version."
  fnm install --lts
fi

exit 0
