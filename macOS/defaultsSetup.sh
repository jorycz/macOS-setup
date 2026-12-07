#!/usr/bin/env bash
# Converted from GUI/AppleScript steps to defaults / PlistBuddy / pmset.
# Target: macOS 27 Golden Gate.
# Run as your normal user; sudo is only asked for pmset.
set -u

PB=/usr/libexec/PlistBuddy
FINDER_PLIST="$HOME/Library/Preferences/com.apple.finder.plist"

# step "<description>" - printed before every setting that is changed
step() { echo "  -> $*"; }
section() { echo; echo "== $* =="; }

# pb_set <key path> <type> <value>   (creates the key if it does not exist)
pb_set() {
  $PB -c "Set :$1 $3" "$FINDER_PLIST" 2>/dev/null \
    || $PB -c "Add :$1 $2 $3" "$FINDER_PLIST"
}

###############################################################################
section "Desktop"
###############################################################################
for p in DesktopViewSettings DesktopViewSettings:IconViewSettings \
         StandardViewSettings StandardViewSettings:IconViewSettings \
         SearchRecentsViewSettings SearchRecentsViewSettings:IconViewSettings; do
  $PB -c "Add :$p dict" "$FINDER_PLIST" 2>/dev/null
done

step "Desktop: Sort By = Date Modified"
pb_set DesktopViewSettings:IconViewSettings:arrangeBy string dateModified

###############################################################################
section "Finder"
###############################################################################
step "Finder: View > Show Path Bar"
defaults write com.apple.finder ShowPathbar   -bool true
step "Finder: View > Show Status Bar"
defaults write com.apple.finder ShowStatusBar -bool true

step "Home: create ~/Applications folder if missing"
mkdir -p "$HOME/Applications"

step "Finder View Options: Show item info"
pb_set StandardViewSettings:IconViewSettings:showItemInfo    bool true
step "Finder View Options: Show icon preview"
pb_set StandardViewSettings:IconViewSettings:showIconPreview bool true
step "Finder View Options: Show Library folder"
chflags nohidden "$HOME/Library"
step "Finder View Options: Always open in icon view"
defaults write com.apple.finder FXPreferredViewStyle -string "icnv"
step "Finder View Options: Group By = Name"
defaults write com.apple.finder FXPreferredGroupBy -string "Name"
step "Finder View Options: Sort By = Name (Finder windows)"
pb_set SearchRecentsViewSettings:IconViewSettings:arrangeBy string name

step "Finder Settings > Advanced: Show all filename extensions"
defaults write NSGlobalDomain   AppleShowAllExtensions -bool true
step "Finder Settings > Advanced: Keep folders on top in windows when sorting by name"
defaults write com.apple.finder _FXSortFoldersFirst          -bool true
step "Finder Settings > Advanced: Keep folders on top on Desktop"
defaults write com.apple.finder _FXSortFoldersFirstOnDesktop -bool true
step "Finder Settings > Advanced: When performing a search = Search the Current Folder"
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"   # current folder

step "Finder Settings > General: Show hard disks on the desktop"
defaults write com.apple.finder ShowHardDrivesOnDesktop     -bool true
step "Finder Settings > General: Show connected servers on the desktop"
defaults write com.apple.finder ShowMountedServersOnDesktop -bool true
step "Finder Settings > General: New Finder windows show Home folder"
defaults write com.apple.finder NewWindowTarget     -string "PfHm"
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/"

###############################################################################
section "Desktop & Dock"
###############################################################################
step "Dock: Position on screen = Right"
defaults write com.apple.dock orientation      -string right
step "Dock: Automatically hide and show the Dock"
defaults write com.apple.dock autohide         -bool true
step "Dock: Do not show suggested and recent apps"
defaults write com.apple.dock show-recents     -bool false
step "Mission Control: Do not automatically rearrange Spaces based on most recent use"
defaults write com.apple.dock mru-spaces       -bool false
step "Mission Control: Group windows by application"
defaults write com.apple.dock expose-group-apps -bool true
step "Desktop: Click wallpaper to reveal desktop = Only in Stage Manager"
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false
step "Global: Ask to keep changes when closing documents"
defaults write NSGlobalDomain NSCloseAlwaysConfirmsChanges -bool true

###############################################################################
section "Control Center / menu bar"
###############################################################################
step "Menu bar: Sound = Always Show"
defaults -currentHost write com.apple.controlcenter Sound -int 18
if pmset -g batt | grep -q InternalBattery; then
  step "Menu bar: Battery > Show Percentage (Mac with battery)"
  defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -int 1
  step "Menu bar: Battery > Show Energy Mode = Always (Mac with battery)"
  defaults -currentHost write com.apple.controlcenter BatteryShowEnergyMode -int 1
fi
step "Menu bar: Fast User Switching = Account Name"
defaults write NSGlobalDomain userMenuExtraStyle -int 1
step "Control Center: Recent documents, applications, and servers = 30"
defaults write com.apple.controlcenter NumberOfRecents -int 30

###############################################################################
section "Energy / Battery / Lock Screen timings (sudo)"
###############################################################################
step "Energy: Prevent automatic sleeping on power adapter when display is off"
sudo pmset -c sleep 0
if pmset -g batt | grep -q InternalBattery; then
  step "Lock Screen: Turn display off on battery after 30 minutes"
  sudo pmset -b displaysleep 30
  step "Lock Screen: Turn display off on power adapter after 1 hour"
  sudo pmset -c displaysleep 60
else
  step "Lock Screen: Turn display off when inactive after 2 hours (Mac without battery)"
  sudo pmset -a displaysleep 120
fi

step "Lock Screen: Require password 5 seconds after screen saver begins or display is turned off (asks for your password)"
sysadminctl -screenLock 5 seconds -password - || echo "WARNING : Could not set screen lock delay." >&2

###############################################################################
section "Keyboard > Text input"
###############################################################################
step "Keyboard: Correct spelling automatically = OFF"
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
step "Keyboard: Capitalize words automatically = OFF"
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled     -bool false
step "Keyboard: Add period with double-space = OFF"
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
step "Keyboard: Use smart quotes = OFF"
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled  -bool false
step "Keyboard: Use smart dashes = OFF"
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled   -bool false

###############################################################################
section "Keyboard Shortcuts > App Shortcuts"
# (@ cmd, ~ option, ^ control, $ shift)
# Menu item titles must match exactly. Relaunch the apps afterwards.
###############################################################################
step "App Shortcuts: Restore Defaults (all applications)"
defaults delete NSGlobalDomain NSUserKeyEquivalents 2>/dev/null
step "App Shortcut (all apps): Zoom = Control+Option+Z"
defaults write NSGlobalDomain NSUserKeyEquivalents -dict-add "Zoom" '^~z'
step "App Shortcut (all apps): Return to Default Size = Control+Option+X"
defaults write NSGlobalDomain NSUserKeyEquivalents -dict-add "Return to Default Size" '^~x'
step "App Shortcut (Terminal): Return to Default Size = Control+Command+X"
defaults write com.apple.Terminal NSUserKeyEquivalents -dict-add "Return to Default Size" '^@x'
# Safari - below in Safari section
step "App Shortcut (Stickies): Paste and Match Style = Command+V"
defaults write com.apple.Stickies NSUserKeyEquivalents -dict-add "Paste and Match Style" '@v'
step "App Shortcut (Notes): Paste and Match Style = Command+V"
defaults write com.apple.Notes    NSUserKeyEquivalents -dict-add "Paste and Match Style" '@v'
step "App Shortcut (Photos): Move 1 Photo to Shared Library = Command+S"
defaults write com.apple.Photos NSUserKeyEquivalents -dict-add "Move 1 Photo to Shared Library" '@s'

###############################################################################
section "Keyboard > Navigation and window tiling shortcuts"
###############################################################################
step "Keyboard: Keyboard navigation = ON (move focus between controls)"
defaults write NSGlobalDomain AppleKeyboardUIMode -int 2
step "App Shortcut (all apps): Window Top Left = Option+Control+1"
defaults write NSGlobalDomain NSUserKeyEquivalents -dict-add "Top Left" '^~1'
step "App Shortcut (all apps): Window Top Right = Option+Control+2"
defaults write NSGlobalDomain NSUserKeyEquivalents -dict-add "Top Right" '^~2'
step "App Shortcut (all apps): Window Bottom Left = Option+Control+3"
defaults write NSGlobalDomain NSUserKeyEquivalents -dict-add "Bottom Left" '^~3'
step "App Shortcut (all apps): Window Bottom Right = Option+Control+4"
defaults write NSGlobalDomain NSUserKeyEquivalents -dict-add "Bottom Right" '^~4'

###############################################################################
section "Keyboard > Input Sources"
###############################################################################
step "Input Sources: Czech - QWERTY, Character Palette, U.S. (takes effect after logout)"
defaults write com.apple.HIToolbox AppleEnabledInputSources -array \
  '<dict><key>InputSourceKind</key><string>Keyboard Layout</string><key>KeyboardLayout ID</key><integer>30778</integer><key>KeyboardLayout Name</key><string>Czech-QWERTY</string></dict>' \
  '<dict><key>Bundle ID</key><string>com.apple.CharacterPaletteIM</string><key>InputSourceKind</key><string>Non Keyboard Input Method</string></dict>' \
  '<dict><key>InputSourceKind</key><string>Keyboard Layout</string><key>KeyboardLayout ID</key><integer>0</integer><key>KeyboardLayout Name</key><string>U.S.</string></dict>'

###############################################################################
section "Keyboard Shortcuts > Restore Defaults (Mission Control, Input Sources, ...)"
###############################################################################
step "Keyboard Shortcuts: Restore Defaults"
defaults delete com.apple.symbolichotkeys AppleSymbolicHotKeys 2>/dev/null

###############################################################################
section "Keyboard Shortcuts > Input Sources: Select the previous input source = OFF"
###############################################################################
step "Keyboard Shortcuts > Input Sources: Select the previous input source = OFF"
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 60 \
  '<dict>
     <key>enabled</key><false/>
     <key>value</key>
     <dict>
       <key>parameters</key>
       <array>
         <integer>32</integer>
         <integer>49</integer>
         <integer>262144</integer>
       </array>
       <key>type</key><string>standard</string>
     </dict>
   </dict>'
###############################################################################
section "Keyboard Shortcuts > Input Sources: Select next source in Input menu = Shift+Command+A"
###############################################################################
step "Keyboard Shortcuts > Input Sources: Select next source in Input menu = Shift+Command+A"
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 61 \
  '<dict>
     <key>enabled</key><true/>
     <key>value</key>
     <dict>
       <key>parameters</key>
       <array>
         <integer>97</integer>
         <integer>0</integer>
         <integer>1179648</integer>
       </array>
       <key>type</key><string>standard</string>
     </dict>
   </dict>'
###############################################################################
section "Keyboard Shortcuts > Mission Control: Show Notification Center = Control+Space"
###############################################################################
step "Keyboard Shortcuts > Mission Control: Show Notification Center = Control+Space"
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 163 \
  '<dict>
     <key>enabled</key><true/>
     <key>value</key>
     <dict>
       <key>parameters</key>
       <array>
         <integer>32</integer>
         <integer>49</integer>
         <integer>262144</integer>
       </array>
       <key>type</key><string>standard</string>
     </dict>
   </dict>'

/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u

###############################################################################
section "Trackpad"
###############################################################################
step "Trackpad: App Exposé = swipe down with three fingers"
defaults write com.apple.dock showAppExposeGestureEnabled -bool true
for d in com.apple.AppleMultitouchTrackpad com.apple.driver.AppleBluetoothMultitouch.trackpad; do
  defaults write "$d" TrackpadThreeFingerVertSwipeGesture -int 2
done

for d in com.apple.AppleMultitouchTrackpad com.apple.driver.AppleBluetoothMultitouch.trackpad; do
  step "Trackpad ($d): Tap to click = ON"
  defaults write "$d" Clicking -bool true
  step "Trackpad ($d): Use trackpad for dragging = ON"
  defaults write "$d" Dragging -bool true
  step "Trackpad ($d): Drag lock = OFF (dragging without drag lock)"
  defaults write "$d" DragLock -bool false
done
step "Trackpad: Tap to click (global + current host)"
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

###############################################################################
section "Magic Mouse"
###############################################################################
for d in com.apple.AppleMultitouchMouse com.apple.driver.AppleBluetoothMultitouch.mouse; do
  step "Mouse ($d): Secondary click = Click Right Side"
  defaults write "$d" MouseButtonMode -string TwoButton
  step "Mouse ($d): Smart zoom = ON"
  defaults write "$d" MouseOneFingerDoubleTapGesture -int 1
  step "Mouse ($d): Swipe between pages (one finger) + full-screen apps (two fingers)"
  defaults write "$d" MouseTwoFingerHorizSwipeGesture -int 2
  step "Mouse ($d): Mission Control = double-tap with two fingers"
  defaults write "$d" MouseTwoFingerDoubleTapGesture -int 3
done

###############################################################################
section "Terminal"
# Font (SF Mono Light 16) and "close if exited cleanly" are stored inside the
# profile; export your configured Pro profile once as Pro.terminal and import it:
#   open "$(dirname "$0")/Pro.terminal"
###############################################################################
proprofile=$(find . -name ProCustom.terminal)
step "Terminal: Importing profile - ${proprofile}"
open "${proprofile}"
# Terminal rewrites "Default Window Settings" from memory when it quits, so the profile is set through the app itself.
step "Terminal: New window with profile = ProCustom, Default and Startup profile = ProCustom"
for _ in {1..20}; do
  osascript -e 'tell application "Terminal" to get settings set "ProCustom"' >/dev/null 2>&1 && break
  sleep 0.5
done
osascript <<'EOS' || echo "WARNING : Could not set Terminal default profile." >&2
tell application "Terminal"
  set default settings to settings set "ProCustom"
  set startup settings to settings set "ProCustom"
end tell
EOS

###############################################################################
section "Safari (needs Full Disk Access for your terminal app; quit Safari first)"
###############################################################################
if ls "$HOME/Library/Containers/com.apple.Safari" >/dev/null 2>&1; then
  ### Keyboard > Shortcuts > App Shortcuts
  step "App Shortcut (Safari): Quit Safari = Control+Option+Q"
  defaults write com.apple.Safari NSUserKeyEquivalents -dict-add "Quit Safari"    '^~q'
  step "App Shortcut (Safari): Duplicate Tab = Control+Option+D"
  defaults write com.apple.Safari NSUserKeyEquivalents -dict-add "Duplicate Tab"  '^~d'

  step "Safari: View > Show Favorites Bar"
  defaults write com.apple.Safari ShowFavoritesBar-v2 -bool true
  step "Safari: View > Show Status Bar"
  defaults write com.apple.Safari ShowOverlayStatusBar -bool true
  step "Safari Settings > General: Safari opens with all windows from last session"
  defaults write com.apple.Safari AlwaysRestoreSessionAtLaunch -bool true
  step "Safari Settings > General: Open \"safe\" files after downloading = OFF"
  defaults write com.apple.Safari AutoOpenSafeDownloads -bool false
  step "Safari Settings > General: Remove history items = Manually"
  defaults write com.apple.Safari HistoryAgeInDaysLimit -int 365000
  step "Safari Settings > General: Remove download list items = Manually"
  defaults write com.apple.Safari DownloadsClearingPolicy -int 0
  step "Safari Settings > Advanced: Show full website address"
  defaults write com.apple.Safari ShowFullURLInSmartSearchField -bool true
  step "Safari Settings > Advanced: Show features for web developers (Develop menu)"
  defaults write com.apple.Safari IncludeDevelopMenu -bool true
  defaults write com.apple.Safari WebKitDeveloperExtrasEnabledPreferenceKey -bool true
  defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2DeveloperExtrasEnabled -bool true
  step "Safari Settings > Advanced: Default encoding = Unicode (UTF-8)"
  defaults write com.apple.Safari WebKitDefaultTextEncodingName -string "utf-8"
  defaults write com.apple.Safari com.apple.Safari.ContentPageGroupIdentifier.WebKit2DefaultTextEncodingName -string "utf-8"
else
  echo "ERROR : Skipping Safari: grant Full Disk Access to your terminal and rerun." >&2
fi

###############################################################################
section "Finder and Dock - non-GUI settings"
###############################################################################
step "Finder: Allow text selection in Quick Look/Preview"
defaults write com.apple.finder QLEnableTextSelection -bool true
step "Finder: Expand File Info panes General, Metadata, Open with, Sharing & Permissions"
defaults write com.apple.finder FXInfoPanesExpanded -dict-add "General" -bool true
defaults write com.apple.finder FXInfoPanesExpanded -dict-add "MetaData" -bool true
defaults write com.apple.finder FXInfoPanesExpanded -dict-add "OpenWith" -bool true
defaults write com.apple.finder FXInfoPanesExpanded -dict-add "Privileges" -bool true
step "Dock: Launchpad - more space in grid (9 x 7)"
# Reset Launchpad: defaults write com.apple.dock ResetLaunchPad -bool true ; killall Dock
defaults write com.apple.dock springboard-columns -int 9
defaults write com.apple.dock springboard-rows -int 7

###############################################################################
section "Applications"
###############################################################################
step "TextEdit: Plain text mode for new documents"
defaults write com.apple.TextEdit RichText -int 0
step "TextEdit: Open and save files as UTF-8"
defaults write com.apple.TextEdit PlainTextEncoding -int 4
defaults write com.apple.TextEdit PlainTextEncodingForWrite -int 4
step "TextEdit: Default plain text font and size = Verdana 14"
defaults write com.apple.TextEdit NSFixedPitchFont -string "Verdana"
defaults write com.apple.TextEdit NSFixedPitchFontSize -int 14
step "TextEdit: Default rich text font and size = Verdana 14"
defaults write com.apple.TextEdit NSFont -string "Verdana"
defaults write com.apple.TextEdit NSFontSize -int 14

###############################################################################
section "Global"
###############################################################################
# afterRebootSetup.sh uses NSNavPanelExpandedStateForSaveMode to detect that this script has run.
step "Global: Expand Save dialogs"
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
step "Global: Do NOT create .DS_Store files on Network or USB volumes"
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

###############################################################################
section "Mission Control"
###############################################################################
step "Mission Control: Add Spaces until there are 4 (needs Device Control and Data Access for the terminal app)"
osascript -l JavaScript "$(dirname "$0")/addSpaces.js" 4 || echo "ERROR : Could not add Spaces, add them manually." >&2

###############################################################################
section "Apply"
###############################################################################
step "Restarting cfprefsd, Finder, Dock and SystemUIServer to apply changes"
killall cfprefsd Finder Dock SystemUIServer 2>/dev/null
echo "Done. Relaunch Safari/Terminal/Notes; log out for keyboard-shortcut changes."

###############################################################################
section "Private settings"
###############################################################################
if [ -d "../macOS-private/" ]
then
  echo "---- PRIVATE REPOSITORY FOUND ----"
  (cd "../macOS-private/" && ./privateInitialSetup.sh)
fi

sync
sleep 3

echo
echo "##############################################"
echo
echo " !!! QUIT this Terminal app & Reboot NOW !!!"
echo
echo "##############################################"
