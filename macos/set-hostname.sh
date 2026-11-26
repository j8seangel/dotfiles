#!/bin/sh
#
# macOS appends "-2", "-3", ... to the local hostname when it thinks the name
# is taken on the network (for example after switching between Wi-Fi and
# wired). This strips that suffix again. It only asks for permission when it
# actually needs to change something.
#
# Based on https://github.com/holman/dotfiles/blob/master/macos/set-hostname.sh
# Unlike the original, it leaves ComputerName (the pretty name, like
# "Jose’s MacBook Pro") alone.

# scutil --set needs root, so each change runs with sudo.
local_name=$(scutil --get LocalHostName)

# if the name ends with a hyphen and a number, remove them
normal_name=$(echo "$local_name" | sed 's/-[0-9][0-9]*$//')

if [ "$normal_name" != "$local_name" ]; then
  echo "Changing LocalHostName from $local_name to $normal_name"
  sudo scutil --set LocalHostName "$normal_name"
fi

# HostName, when set, is what `hostname`, $HOST and the iTerm title show.
# Pinning it keeps them stable even if macOS adds the suffix again later.
if [ "$(scutil --get HostName 2>/dev/null)" != "$normal_name" ]; then
  echo "Setting HostName to $normal_name"
  sudo scutil --set HostName "$normal_name"
fi
