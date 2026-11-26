#!/bin/sh
#
# AI agents and skills
#
# Claude Code (native installer), its plugins, and the caveman CLI.

if ! command -v claude >/dev/null 2>&1
then
  echo "  Installing Claude Code."
  curl -fsSL https://claude.ai/install.sh | bash
fi
export PATH="$HOME/.local/bin:$PATH"

# Claude Code plugins: "<github repo> <plugin@marketplace>"
while read -r repo plugin
do
  if ! claude plugin list 2>/dev/null | grep -q "$plugin"
  then
    echo "  Installing Claude plugin $plugin."
    claude plugin marketplace add "$repo"
    claude plugin install "$plugin"
  fi
done <<EOF
JuliusBrussee/caveman caveman@caveman
DietrichGebert/ponytail ponytail@ponytail
EOF

# caveman CLI is a global npm package, so it needs fnm's node.
# script/install runs ai/ before node/, so make sure node exists first.
"$(dirname "$0")/../node/install.sh"
command -v fnm >/dev/null 2>&1 && eval "$(fnm env --shell bash)"
if command -v npm >/dev/null 2>&1 && ! command -v caveman >/dev/null 2>&1
then
  echo "  Installing caveman CLI."
  npm install -g @caveman-ai/cli
fi

exit 0
