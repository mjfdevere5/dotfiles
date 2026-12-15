#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Convert to Rima's Recipes
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🍲
# @raycast.packageName Rima's Recipes
# @raycast.description Send the recipe open in Chrome to the Rima's Recipes cloud task.

# Reads the Fire URL and token from the macOS Keychain (see the install steps).
FIRE_URL=$(security find-generic-password -s "rimas-recipes-fire-url" -w 2>/dev/null)
TOKEN=$(security find-generic-password -s "rimas-recipes-token" -w 2>/dev/null)
if [ -z "$FIRE_URL" ] || [ -z "$TOKEN" ]; then
  echo "Missing Fire URL or token in Keychain"
  exit 1
fi

# The active Chrome tab.
PAGE_URL=$(osascript -e 'tell application "Google Chrome" to get URL of active tab of front window' 2>/dev/null)
PAGE_TITLE=$(osascript -e 'tell application "Google Chrome" to get title of active tab of front window' 2>/dev/null)
case "$PAGE_URL" in
  http://*|https://*) ;;
  *) echo "No web page open in Chrome"; exit 1 ;;
esac

# Escape for JSON (backslashes, quotes, tabs, newlines).
json_escape() { printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/\t/ /g' | tr '\n' ' '; }
TEXT="Recipe page: $(json_escape "$PAGE_URL") (title: $(json_escape "$PAGE_TITLE"))"

RESPONSE=$(curl -sS -w '\n%{http_code}' -X POST "$FIRE_URL" \
  -H "Authorization: Bearer $TOKEN" \
  -H "anthropic-beta: experimental-cc-routine-2026-04-01" \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d "{\"text\": \"$TEXT\"}" 2>&1)
STATUS=$(printf '%s' "$RESPONSE" | tail -n 1)
BODY=$(printf '%s' "$RESPONSE" | sed '$d')

if [ "$STATUS" != "200" ]; then
  echo "Failed (HTTP $STATUS)"
  exit 1
fi

SESSION_URL=$(printf '%s' "$BODY" | grep -o '"claude_code_session_url" *: *"[^"]*"' | sed 's/.*"\(https[^"]*\)"/\1/')
if [ -n "$SESSION_URL" ]; then
  printf '%s' "$SESSION_URL" | pbcopy
  open "$SESSION_URL"
  echo "Sent to Rima's Recipes: session opened"
else
  echo "Sent to Rima's Recipes"
fi
