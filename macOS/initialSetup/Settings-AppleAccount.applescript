global closeSeq
set closeSeq to 0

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

do shell script "open 'x-apple.systempreferences:com.apple.systempreferences.AppleIDSettings'"
delay 2

tell application "System Events"
	tell application process "System Settings"
		
		repeat 100 times
			try
				if (splitter group 1 of group 1 of window 1 exists) then exit repeat
			end try
			delay 0.2
		end repeat
		
		### macOS 27: detail pane is group 3 of the splitter group (was group 2)
		### (window title changes between pages, so always use the full path with "window 1")
		
		delay 1
		repeat 50 times
			if (button 1 of group 3 of scroll area 1 of group 1 of group 3 of splitter group 1 of group 1 of window 1 exists) then exit repeat
			delay 0.2
		end repeat
		
		### iCloud is the first button in the 3rd group (Apple Account page)
		if not (button 1 of group 3 of scroll area 1 of group 1 of group 3 of splitter group 1 of group 1 of window 1 exists) then
			log "---> Apple Account / iCloud is NOT configured!"
			tell application "System Settings" to quit
			return
		end if
		
		click button 1 of group 3 of scroll area 1 of group 1 of group 3 of splitter group 1 of group 1 of window 1
		delay 1
		
		### iCloud page: group 2 is "Saved to iCloud" (button 1 = See All, 2 = Photos, 3 = Drive)
		repeat 50 times
			try
				if (value of static text 1 of group 2 of scroll area 1 of group 1 of group 3 of splitter group 1 of group 1 of window 1) = "Saved to iCloud" then exit repeat
			end try
			delay 0.2
		end repeat
		click button 3 of group 2 of scroll area 1 of group 1 of group 3 of splitter group 1 of group 1 of window 1
		delay 1
		
		### iCloud Drive sheet
		repeat 50 times
			if (sheet 1 of window 1 exists) then exit repeat
			delay 0.2
		end repeat
		delay 1
		
		set sheetContent to scroll area 1 of scroll area 1 of group 1 of sheet 1 of window 1
		set documentsInCloud to missing value
		repeat with x in (checkboxes of every group of sheetContent)
			repeat with cb in x
				if description of cb = "Toggle for Desktop & Documents Folders" then set documentsInCloud to cb
			end repeat
		end repeat
		
		if documentsInCloud is missing value then
			log "---> WARNING: Desktop & Documents Folders switch not found."
		else
			tell documentsInCloud
				if not (its value as boolean) then click documentsInCloud
			end tell
			
			### For some reason, checkbox is disabled in GUI right after turned on, but sync stays enabled. Just turn it on in GUI again ...
			delay 2
			tell documentsInCloud
				if not (its value as boolean) then click documentsInCloud
			end tell
			delay 1
		end if
		
		### Close the sheet (Done button), ask for user attention only if it fails
		set closeSeq to 0
		repeat until not (sheet 1 of window 1 exists)
			try
				click button 1 of group 1 of sheet 1 of window 1
			end try
			delay 1
			set closeSeq to closeSeq + 1
			if closeSeq > 10 then
				log "---> WARNING: iCloud Drive dialog was not closed automatically. Close it manually."
				exit repeat
			end if
		end repeat
		
	end tell
end tell

delay 1
tell application "System Settings" to quit

log "SCRIPT END."
