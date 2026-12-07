# See it in action

* On YouTube https://youtu.be/NtREW4gOSgs

# macOS setup

* install git
```
xcode-select --install
```
* clone repository
```
git clone https://github.com/jorycz/macOS-setup
```
* run initialSetup.sh & reboot
```
cd macOS-setup
./initialSetup.sh
sudo shutdown -r now
```
* run afterRebootSetup.sh and let all apps sync
```
./afterRebootSetup.sh
```

In case you need to run one Apple Script, run:
```
./macOS/guiSetup.sh ./macOS/initialSetup/Finder.applescript
```

# macOS version

* macOS 27 Golden Gate

# List of Global Settings - using Terminal

* Set ZSH shell as default (should be already)
* Computer Name
* Enable Firewall

# List of Settings - using defaults / PlistBuddy / pmset (macOS/defaultsSetup.sh)

Run automatically by `initialSetup.sh` after the Apple Scripts. Run manually with `./macOS/defaultsSetup.sh`.

* Desktop : Sort By Date Modified
* Finder : Group By Name, Sort By Name, Show Path Bar, Status Bar, create ~/Applications, item info, icon preview, Library folder, icon view by default, all filename extensions, folders on top, search current folder, hard disks & servers on Desktop, new windows show HOME
* Desktop & Dock : Dock position/auto-hide/recents, Spaces order, group windows, click wallpaper, ask to keep changes
* Control Center : Sound, Battery percentage and Energy Mode (Mac with battery only), Fast User Switching in menu bar, recent items count = 30
* Energy / Lock Screen : prevent sleep on power adapter, display sleep timings (sudo pmset), require password after 5 seconds (sysadminctl -screenLock)
* Magic Mouse : secondary click, smart zoom, swipe gestures, Mission Control
* Keyboard : navigation, window tiling shortcuts, text input corrections off, Notification Center and Input Sources shortcuts, App Shortcuts (Zoom, Return to Default Size, Safari, Stickies, Notes, Photos)
* Trackpad : tap to click, dragging without drag lock, App Exposé (three-finger swipe down)
* Input Sources : Czech – QWERTY, Character Palette, U.S. (com.apple.HIToolbox)
* Mission Control : 4 Spaces (macOS/addSpaces.js - JXA, clicks the "+" button with mouse events; adjust PLUS_X/PLUS_Y in the script if it misses)
* Terminal : import ProCustom profile (font, close if shell exited cleanly) and set it as default
* Safari : Remove history items manually, Favorites/Status bar, restore session, downloads, full URL, developer menu, UTF-8
* Finder : Quick Look text selection, expanded File Info panes
* Dock : Launchpad grid 9 x 7
* TextEdit : plain text mode, UTF-8, Verdana 14 (plain and rich text)
* Global : expanded Save dialogs, no .DS_Store on network/USB volumes
* Private repository (`../macOS-private/privateInitialSetup.sh`) is run at the end if found

`afterRebootSetup.sh` opens Messages, Music, Calendar, Notes, Reminders and Photos for first sync.

# List of Settings - using Apple Script

## initialSetup

Scripts with the `-TOTEST` suffix (Settings-AppleAccount, Settings-AppleIntelligenceAndSiri, Settings-TouchIDAndPassword) are not run by `guiSetup.sh` until they are tested and renamed back to `.applescript`. Allow your terminal app in System Settings > Privacy & Security > Automation and Device Control and Data Access.

### Finder
* Add NAS to Connect to Server (CMD + K)
* Settings...
  * Sidebar
    * Recents : FALSE
	* HOME FOLDER : TRUE

### Settings-AppleAccount
* Apple Account > iCloud > Drive > Desktop & Documents Folders : TRUE

### Settings-AppleIntelligenceAndSiri
* Apple Intelligence & Siri > Custom shortcut to open AI or Siri (Globe + Space or S)

### Settings-Keyboard-Dictation
* Keyboard
  * Dictation : TRUE
  * Dictation > Languages : Add Czechia

### Settings-TouchIDAndPassword
* Touch ID & Password > Enable unlock with Apple Watch (in case Watch word is found in name) : TRUE

## afterRebootSetup

### Notes
* Sort notes by : Title
