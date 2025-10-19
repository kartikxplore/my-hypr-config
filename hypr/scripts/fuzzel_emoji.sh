#!/bin/bash

# A simple emoji picker for Fuzzel that doesn't need rofimoji.
# It downloads an emoji list if one doesn't exist.

EMOJI_FILE="$HOME/.cache/emoji-list.txt"
EMOJI_URL="https://raw.githubusercontent.com/Mange/rofi-emoji/master/emoji.txt"

# Download the emoji list if it doesn't exist
if [ ! -f "$EMOJI_FILE" ]; then
    notify-send "Emoji Picker" "Downloading emoji list for the first time..."
    mkdir -p "$(dirname "$EMOJI_FILE")"
    
    # Use curl or wget to download the file
    if command -v curl &> /dev/null; then
        curl -L "$EMOJI_URL" -o "$EMOJI_FILE"
    elif command -v wget &> /dev/null; then
        wget -qO "$EMOJI_FILE" "$EMOJI_URL"
    else
        notify-send -u critical "Emoji Picker Error" "Please install 'curl' or 'wget' to download the emoji list."
        exit 1
    fi
    
    # Check if download was successful
    if [ ! -s "$EMOJI_FILE" ]; then
        notify-send -u critical "Emoji Picker Error" "Failed to download emoji list."
        rm "$EMOJI_FILE"
        exit 1
    fi
fi

# 1. Cat the emoji list.
# 2. Pipe it into fuzzel with a prompt.
# 3. 'awk' prints just the emoji itself (the first field).
# 4. 'wl-copy' copies the selected emoji to the clipboard.
# 5. The '-n' for wl-copy prevents it from adding a newline.
< "$EMOJI_FILE" fuzzel -d -i -p "Emoji › " | awk '{print $1}' | wl-copy -n

# Optional: Send a notification that the emoji was copied
# 'wl-paste' gets the emoji we just copied
notify-send "'$(wl-paste)' copied to clipboard."