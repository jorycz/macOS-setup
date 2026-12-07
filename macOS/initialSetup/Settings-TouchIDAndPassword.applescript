
(*
### This piece of code is to identify all UI elements inside any other (window, group, scroll area, ...)
repeat with x in UI elements
	log class of x & name of x
end repeat

### This piece of code is to identify all UI elements with properties inside any other
repeat with x in UI elements
	set props to get properties of x
	log props
	log "----------------------------"
end repeat

### RUN Apple Script from Terminal: osascript YourScript.scpt
*)

tell application "System Settings" to quit
delay 1

do shell script "open 'x-apple.systempreferences:com.apple.Touch-ID-Settings.extension'"
delay 2

tell application "System Events"
	tell application process "System Settings"
		
		repeat 100 times
			try
				if (splitter group 1 of group 1 of window 1 exists) then exit repeat
			end try
			delay 0.2
		end repeat
		delay 1
		
		### Always use full path with "window 1" (window title changes between pages)
		set watchSwitch to missing value
		repeat with g in (groups of scroll area 1 of group 1 of group 3 of splitter group 1 of group 1 of window 1)
			try
				if (value of static text 1 of g) contains "Watch" then set watchSwitch to checkbox 1 of g
			end try
		end repeat
		
		if watchSwitch is missing value then
			log "---> Apple Watch unlock switch NOT FOUND (no paired Apple Watch or Touch ID & Password not available)."
			tell application "System Settings" to quit
			delay 1
			return
		end if
		
		### Enable unlock with Apple Watch
		tell watchSwitch
			if not (its value as boolean) then
				delay 0.5
				click watchSwitch
				delay 0.5
			end if
		end tell
		
		### Authentication sheet - wait until the user finishes it
		if sheet 1 of window 1 exists then
			log "---> Waiting until dialog is closed by user ..."
			repeat until not (sheet 1 of window 1 exists)
				delay 3
			end repeat
		end if
		
	end tell
end tell

delay 1
tell application "System Settings" to quit

log "SCRIPT END."
