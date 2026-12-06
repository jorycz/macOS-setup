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

* macOS 15 Sequoia

# List of Global Settings - using Terminal

* Set ZSH shell as default (should be already)
* Computer Name
* Enable Firewall

# List of Settings - using defaults / PlistBuddy / pmset (macOS/defaultsSetup.sh)

Run automatically by `initialSetup.sh` after the Apple Scripts. Run manually with `./macOS/defaultsSetup.sh`.

* Desktop : Sort By Date Modified
* Finder : Group By Name, Sort By Name, Show Path Bar, Status Bar, create ~/Applications, item info, icon preview, Library folder, icon view by default, all filename extensions, folders on top, search current folder, hard disks & servers on Desktop, new windows show HOME
* Desktop & Dock : Dock position/auto-hide/recents, Spaces order, group windows, click wallpaper, ask to keep changes
* Control Center : Sound, Battery percentage and Fast User Switching in menu bar
* Energy / Lock Screen : prevent sleep on power adapter, display sleep timings (sudo pmset)
* Magic Mouse : secondary click, smart zoom, swipe gestures, Mission Control
* Keyboard : navigation, window tiling shortcuts, text input corrections off, Notification Center and Input Sources shortcuts, App Shortcuts (Zoom, Return to Default Size, Safari, Stickies, Notes, Photos)
* Trackpad : tap to click, dragging without drag lock, App Exposé (three-finger swipe down)
* Terminal : import ProCustom profile (font, close if shell exited cleanly) and set it as default
* Safari : Favorites/Status bar, restore session, downloads, full URL, developer menu, UTF-8

# List of Settings - using Apple Script

## initialSetup

### Dock-MissionControl
* Add 3 Spaces if less than 3 Spaces detected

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

### Settings-ControlCenter
* Control Center
  * Battery
	* Show Energy Mode : Always
  * Recent documents, applications, and servers : 30

### Settings-DesktopAndDock
* Desktop & Dock
* Shortcuts...
  * Set Mouse Button 3 to Application Windows (App Expose)

### Settings-Keyboard-Dictation
* Keyboard
  * Dictation : TRUE
  * Dictation > Languages : Add Czechia

### Settings-Keyboard-InputSources
* Keyboard
  * ~~Automatically switch to a document's input source : TRUE~~
  * Click on + and add Czech – QWERTY input source ...

### Settings-LockScreen
* Lock Screen
  * Require password after screen saver begins or display is turned off : After 5 seconds

### Settings-TouchIDAndPassword
* Touch ID & Password > Enable unlock with Apple Watch (in case Watch word is found in name) : TRUE

## afterRebootSetup

### Notes
* Sort notes by : Title

### Safari
* View > Show Sidebar
* Settings...
  * General
	* Remove history items : Manually

# List of Settings - using Terminal

* afterRebootSetup.sh opens Messages, Music, Calendar, Notes, Reminders and Photos for first sync

* Finder - Allowing text selection in Quick Look/Preview in Finder by default
* Finder - Expand the following File Info panes: General, Metadata, Open with, and Sharing & Permissions
* Dock - Launchpad - show more apps in grid
* TextEdit - Use plain text mode for new TextEdit documents
* TextEdit - Open and save files as UTF-8 in TextEdit
* TextEdit - Set default plain text font and size
  * Verdana, size 14
* TextEdit - Set default rich text font and size
  * Verdana, size 14
* Global - Expand Save dialogs
* Global - Do NOT create .DS_Store files on Network or USB volumes
