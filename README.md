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

* Desktop : Sort By Date Created
* Finder : Show Path Bar, Status Bar, create ~/Applications, item info, icon preview, Library folder, icon view by default, all filename extensions, folders on top, search current folder, hard disks & servers on Desktop, new windows show HOME
* Desktop & Dock : Dock position/auto-hide/recents, Spaces order, group windows, click wallpaper, ask to keep changes
* Control Center : Sound and Battery percentage in menu bar
* Energy / Lock Screen : prevent sleep on power adapter, display sleep timings (sudo pmset)
* Keyboard : text input corrections off, Notification Center and Input Sources shortcuts, App Shortcuts (Zoom, Return to Default Size, Safari, Stickies, Notes)
* Trackpad : tap to click, dragging without drag lock
* Terminal : import ProCustom profile (font, close if shell exited cleanly) and set it as default
* Safari : Favorites/Status bar, restore session, downloads, full URL, developer menu, UTF-8

# List of Settings - using Apple Script

## initialSetup

### Dock-MissionControl
* Add 3 Spaces if less than 3 Spaces detected

### Finder
* Add NAS to Connect to Server (CMD + K)
* Show View Options
  * Group By : Name
  * Sort By : Name
  * Click > Use as Defaults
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
  * Fast User Switching
    * Show in Menu Bar : Account Name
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

### Settings-Keyboard-Shortcuts
* Keyboard > Keyboard Shortcuts...
  * App Shortcuts
    * All Applications (Terminal mainly)
	  * Window Top Left : Option + Control + 1
	  * Window Top Right : Option + Control + 2
	  * Window Bottom Left : Option + Control + 3
	  * Window Bottom Right : Option + Control + 4
	* Photos
	  * Move 1 Photo to Shared Library : Command + S

### Settings-LockScreen
* Lock Screen
  * Require password after screen saver begins or display is turned off : After 5 seconds

### Settings-Mouse-Apple-Magic-Mouse
* Mouse (Apple Mouse only)
  * Secondary click : Right Click
  * Smart zoom : TRUE
  * Swipe between pages : Scroll Left or Right with One Finger
  * Swipe between full-screen applications : TRUE
  * Mission Control : TRUE

### Settings-TouchIDAndPassword
* Touch ID & Password > Enable unlock with Apple Watch (in case Watch word is found in name) : TRUE

### Settings-Trackpad
* Trackpad
  * More Gestures > App Exposé : Swipe Down with Three Fingers

## afterRebootSetup

### Notes
* Sort notes by : Title

### Safari
* View > Show Sidebar
* Settings...
  * General
	* Remove history items : Manually

### X-Run-Last
* Open Application (for initial confirmation / sync)
  * Messages
  * Music
  * Calendar
  * Notes
  * Reminders
  * Photos

# List of Settings - using Terminal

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
