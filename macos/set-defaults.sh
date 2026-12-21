#!/bin/sh
###############################################################################
# System                                                                      #
###############################################################################

# Keyboard
  # Set key repeat rate (minimum 1)
  # Off: 300000
  # Slow: 120
  # Fast: 2
  defaults write NSGlobalDomain KeyRepeat -int 2
  # Set delay until repeat (in 15 ms units)
  # Long: 120 (1800 ms)
  # Short: 15 (225 ms)
  defaults write NSGlobalDomain InitialKeyRepeat -int 25
  # "Move focus to next window" = ⌘º (Spanish layout; keycode 10, 1048576 = ⌘)
  defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 27 \
    "<dict><key>enabled</key><true/><key>value</key><dict><key>parameters</key><array><integer>65535</integer><integer>10</integer><integer>1048576</integer></array><key>type</key><string>standard</string></dict></dict>"
  # Apply hotkey changes without logout
  /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true

# Icon size of Dock items
  defaults write com.apple.dock tilesize -int 30

# Lock the Dock size
  defaults write com.apple.dock size-immutable -bool true

# Not show recent apps in dock
  defaults write com.apple.dock show-recents -bool FALSE

# Dock magnification
  defaults write com.apple.dock magnification -bool true

# Icon size of magnified Dock items
  defaults write com.apple.dock largesize -int 40

# Dock items, left to right. Rebuilt on every run, so manual Dock changes are
# reset. Apps that are not installed are skipped. Needs dockutil (Brewfile).
  if command -v dockutil >/dev/null; then
    dockutil --remove all --no-restart >/dev/null
    for app in \
      /System/Applications/Apps.app \
      /Applications/Safari.app \
      "/Applications/Google Chrome.app" \
      /System/Applications/Mail.app \
      "/System/Applications/System Settings.app" \
      /System/Applications/Reminders.app \
      /System/Applications/Notes.app \
      /Applications/iTerm.app \
      "/Applications/Visual Studio Code.app" \
      /Applications/Slack.app
    do
      [ -d "$app" ] && dockutil --add "$app" --no-restart >/dev/null
    done
    dockutil --add "$HOME/Downloads" --view fan --display stack --sort dateadded --no-restart >/dev/null
  fi

# Trackpad:
  # Silent clicking
  # defaults write com.apple.AppleMultitouchTrackpad ActuationStrength -int 0
  # Force Click and haptic feedback disable
  # defaults write NSGlobalDomain com.apple.trackpad.forceClick -bool false
  # defaults write com.apple.AppleMultitouchTrackpad ForceSuppressed -bool true
  # defaults write com.apple.AppleMultitouchTrackpad ActuateDetents -bool false

# Save screenshots to ~/Screenshots
  # mkdir -p "${HOME}/Screenshots"
  # defaults write com.apple.screencapture location -string "${HOME}/Screenshots"

# Menu bar: show battery percentage
  defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true

# Hot corners
# Possible values:
#  0: no-op
#  2: Mission Control
#  3: Show application windows
#  4: Desktop
#  5: Start screen saver
#  6: Disable screen saver
# 10: Put display to sleep
# 12: Notification Center
# 13: Lock Screen
# 14: Quick Note
# Top left screen corner → Lock Screen
# defaults write com.apple.dock wvous-tl-corner -int 13
# defaults write com.apple.dock wvous-tl-modifier -int 0
# Top right screen corner → Application windows
# defaults write com.apple.dock wvous-tr-corner -int 3
# defaults write com.apple.dock wvous-tr-modifier -int 0
# Bottom left screen corner → Mission Control
# defaults write com.apple.dock wvous-bl-corner -int 2
# defaults write com.apple.dock wvous-bl-modifier -int 0
# Bottom right screen corner → Desktop
  defaults write com.apple.dock wvous-br-corner -int 4
  defaults write com.apple.dock wvous-br-modifier -int 0

# Make it inmutable
# defaults write com.apple.Dock position-immutable -bool true; killall Dock
# defaults write com.apple.Dock size-immutable -bool true; killall Dock
# defaults write com.apple.Dock contents-immutable -bool true; killall Dock


###############################################################################
# Terminal & iTerm2                                                           #
###############################################################################

# Enable Secure Keyboard Entry in Terminal.app
# See: https://security.stackexchange.com/a/47786/8918
defaults write com.apple.terminal SecureKeyboardEntry -bool true

# Specify the preferences directory
defaults write com.googlecode.iterm2.plist PrefsCustomFolder -string "~/.dotfiles/iTerm2"
# Tell iTerm2 to use the custom preferences in the directory
defaults write com.googlecode.iterm2.plist LoadPrefsFromCustomFolder -bool true



###############################################################################
# Photos                                                                      #
###############################################################################

# Prevent Photos from opening automatically when devices are plugged in
defaults -currentHost write com.apple.ImageCapture disableHotPlug -bool true

###############################################################################
# Transmission.app                                                            #
###############################################################################

# Use `~/Downloads` to store completed downloads
defaults write org.m0k.transmission DownloadLocationConstant -bool true

# Don’t prompt for confirmation before downloading
defaults write org.m0k.transmission DownloadAsk -bool false
defaults write org.m0k.transmission MagnetOpenAsk -bool false

# Trash original torrent files
defaults write org.m0k.transmission DeleteOriginalTorrent -bool true

# Hide the donate message
defaults write org.m0k.transmission WarningDonate -bool true
# Hide the legal disclaimer
defaults write org.m0k.transmission WarningLegal -bool true

# IP block list.
# Source: https://giuliomac.wordpress.com/2014/02/19/best-blocklist-for-transmission/
defaults write org.m0k.transmission BlocklistNew -bool true
defaults write org.m0k.transmission BlocklistURL -string "https://github.com/sahsu/transmission-blocklist/releases/latest/download/blocklist.gz"
defaults write org.m0k.transmission BlocklistAutoUpdate -bool true

# Randomize port on launch
defaults write org.m0k.transmission RandomPort -bool true


##############################################################################
# Security                                                                   #
##############################################################################
# Based on:
# https://github.com/drduh/macOS-Security-and-Privacy-Guide
# https://benchmarks.cisecurity.org/tools2/osx/CIS_Apple_OSX_10.12_Benchmark_v1.0.0.pdf

# Firewall. Since macOS 15 writes to /Library/Preferences/com.apple.alf are
# ignored; socketfilterfw is the supported interface.
FW=/usr/libexec/ApplicationFirewall/socketfilterfw
sudo $FW --setglobalstate on

# Enable firewall stealth mode (no response to ICMP / ping requests)
sudo $FW --setstealthmode on

# Do not automatically allow signed software to receive incoming connections
#sudo $FW --setallowsigned off

# Keep system.log for 90 days
#sudo perl -p -i -e 's/rotate=seq compress file_max=5M all_max=50M/rotate=utc compress file_max=5M ttl=90/g' "/etc/asl.conf"

# Disable wifi captive portal
#sudo defaults write /Library/Preferences/SystemConfiguration/com.apple.captive.control Active -bool false

# Disable remote apple events
# sudo systemsetup -setremoteappleevents off

# Disable remote login
# sudo systemsetup -setremotelogin off

# Disable wake-on LAN
# sudo systemsetup -setwakeonnetworkaccess off

# Disable file-sharing via SMB
# sudo launchctl disable system/com.apple.smbd

# Display login window as name and password
#sudo defaults write /Library/Preferences/com.apple.loginwindow SHOWFULLNAME -bool true

# Do not show password hints
#sudo defaults write /Library/Preferences/com.apple.loginwindow RetriesUntilHint -int 0

# Disable guest account login
sudo defaults write /Library/Preferences/com.apple.loginwindow GuestEnabled -bool false

# Touch ID for sudo. sudo_local survives macOS updates (unlike /etc/pam.d/sudo).
# Only created when missing, so manual edits are kept.
[ -f /etc/pam.d/sudo_local ] || \
  sed 's/^#auth/auth/' /etc/pam.d/sudo_local.template | sudo tee /etc/pam.d/sudo_local >/dev/null

# Keep the login keychain unlocked across sleep and idle (no -l, no -t).
# With -l, every unlock re-prompts for the keychain password (claude, gh, bitwarden).
security set-keychain-settings ~/Library/Keychains/login.keychain-db

# Destroy FileVault key when going into standby mode, forcing a re-auth.
# Source: https://web.archive.org/web/20160114141929/http://training.apple.com/pdf/WP_FileVault2.pdf
#sudo pmset destroyfvkeyonstandby 1

# Disable Bonjour multicast advertisements
#sudo defaults write /Library/Preferences/com.apple.mDNSResponder.plist NoMulticastAdvertisements -bool true

# Disable the crash reporter
#defaults write com.apple.CrashReporter DialogType -string "none"

# Log installation events for a year
#sudo perl -p -i -e 's/rotate=seq compress file_max=50M all_max=150M/rotate=utc compress file_max=50M ttl=365/g' "/etc/asl/com.apple.install"



################################################
# Standard System Changes                      #
################################################
# Save to disk (not to iCloud) by default
# defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# Always open documents/windows as tabs (e.g. VS Code Open Folder → new tab)
defaults write NSGlobalDomain AppleWindowTabbingMode -string always

# Automatically quit printer app once the print jobs complete
defaults write com.apple.print.PrintingPrefs "Quit When Finished" -bool true

# Disable automatic termination of inactive apps
# defaults write NSGlobalDomain NSDisableAutomaticTermination -bool true

# Check for software updates automatically (user-domain SoftwareUpdate keys are ignored)
sudo defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticCheckEnabled -bool true

###############################################################################
# Trackpad, mouse, keyboard, Bluetooth accessories, and input                 #
###############################################################################

# Trackpad: enable tap to click for this user and for the login screen
# (AppleMultitouchTrackpad = built-in trackpad, AppleBluetoothMultitouch = Magic Trackpad)
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# Trackpad: map bottom right corner to right-click
# defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadCornerSecondaryClick -int 2
# defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad TrackpadRightClick -bool true
# defaults -currentHost write NSGlobalDomain com.apple.trackpad.trackpadCornerClickBehavior -int 1
# defaults -currentHost write NSGlobalDomain com.apple.trackpad.enableSecondaryClick -bool true

# Disable 'natural' (Lion-style) scrolling
# defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

# Enable full keyboard access for all controls (e.g. enable Tab in modal dialogs)
# defaults write NSGlobalDomain AppleKeyboardUIMode -int 3

# Use scroll gesture with the Ctrl (^) modifier key to zoom
# defaults write com.apple.universalaccess closeViewScrollWheelToggle -bool true
# defaults write com.apple.universalaccess HIDScrollZoomModifierMask -int 262144
# Follow the keyboard focus while zoomed in
# defaults write com.apple.universalaccess closeViewZoomFollowsFocus -bool true

# Disable press-and-hold for keys in favor of key repeat
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# Disable auto-correct
# defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false



###############################################################################
# Finder Configs                                                              #
###############################################################################
# Set Desktop as the default location for new Finder windows
# For other paths, use 'PfLo' and 'file:///full/path/here/'
defaults write com.apple.finder NewWindowTarget -string "PfDe"
defaults write com.apple.finder NewWindowTargetPath -string "file://${HOME}/Desktop/"

# show hidden files by default
defaults write com.apple.finder AppleShowAllFiles -bool true

# show all filename extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# performing a search, search the current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# show path bar
defaults write com.apple.finder ShowPathbar -bool true

# Show status bar
defaults write com.apple.finder ShowStatusBar -bool true

# Avoid creating .DS_Store files on network volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# Show the ~/Library folder
chflags nohidden ~/Library

# allow quitting via ⌘ + Q; doing so will also hide desktop icons
# defaults write com.apple.finder QuitMenuItem -bool true

###############################################################################
# Energy saving                                                               #
###############################################################################

# Restart automatically if the computer freezes
# sudo systemsetup -setrestartfreeze on

# Sleep the display after 15 minutes
# sudo pmset -a displaysleep 15

# Disable machine sleep while charging
# sudo pmset -c sleep 0

# Set machine sleep to 5 minutes on battery
# sudo pmset -b sleep 5

# Never go into computer sleep mode
# sudo systemsetup -setcomputersleep Off > /dev/null

# Hibernation mode
# 0: Disable hibernation (speeds up entering sleep mode)
# 3: Copy RAM to disk so the system state can still be restored in case of a
#    power failure.
# sudo pmset -a hibernatemode 0

# Remove the sleep image file to save disk space
# sudo rm /private/var/vm/sleepimage
# Create a zero-byte file instead…
# sudo touch /private/var/vm/sleepimage
# …and make sure it can’t be rewritten
# sudo chflags uchg /private/var/vm/sleepimage


###############################################################################
# Time Machine                                                                #
###############################################################################

# Prevent Time Machine from prompting to use new hard drives as backup volume
defaults write com.apple.TimeMachine DoNotOfferNewDisksForBackup -bool true


###############################################################################
# Activity Monitor                                                            #
###############################################################################

# Show the main window when launching Activity Monitor
# defaults write com.apple.ActivityMonitor OpenMainWindow -bool true

# Visualize CPU usage in the Activity Monitor Dock icon
# defaults write com.apple.ActivityMonitor IconType -int 5

# Show all processes in Activity Monitor
# defaults write com.apple.ActivityMonitor ShowCategory -int 100

# Sort Activity Monitor results by CPU usage
# defaults write com.apple.ActivityMonitor SortColumn -string "CPUUsage"
# defaults write com.apple.ActivityMonitor SortDirection -int 0



###############################################################################
# Apply                                                                       #
###############################################################################

# Restart affected apps so the settings above take effect
killall Dock Finder SystemUIServer ControlCenter 2>/dev/null || true