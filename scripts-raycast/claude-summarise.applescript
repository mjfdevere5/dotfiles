#!/usr/bin/osascript

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Summarise This Tab
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 📝
# @raycast.packageName Prompt for Claude Chrome extension
# @raycast.description Pastes a summarise prompt with the current Chrome tab's title and URL.

tell application "Google Chrome"
	set pageTitle to title of active tab of front window
	set pageURL to URL of active tab of front window
end tell

set msg to quote & pageTitle & quote & ":" & linefeed & pageURL & linefeed & linefeed & "Please summarise."

-- Keep whatever was on the clipboard so we can put it back afterwards
try
	set oldClip to the clipboard
on error
	set oldClip to ""
end try

set the clipboard to msg
tell application "System Events" to keystroke "v" using command down

delay 0.3
set the clipboard to oldClip
