#!/usr/bin/env nix-shell
#!nix-shell -i bash -p yt-dlp -I nixpkgs=channel:nixpkgs-unstable

# Synchronize a folder with the associated playlist in playlists.txt

if [ $# -eq 0 ]; then
    printf "Usage: $0 <folder_name|all>\n\n"
    printf "Registered folders: \033[94m$(awk '{print $1}' ./playlists.txt | tr '\n' ' ')\033[0m\n"
    exit 1
fi

# Get current script dir
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$1" = "all" ]; then
    while read -r name url; do
        [ -n "$name" ] &&
        [ -n "$url" ] &&
        echo "---------- SYNCHRONIZING $name ----------" &&
        mkdir -p "$name" &&
        cd "$name" &&
        "$SCRIPT_DIR/dl.sh" "$url"
    done < ./playlists.txt
else
    url=$(grep "^$1 " ./playlists.txt | cut -d' ' -f2-)
    if [ -n "$url" ]; then
        echo "---------- SYNCHRONIZING $1 ----------"
        mkdir -p "$1" &&
        cd "$1" &&
        "$SCRIPT_DIR/dl.sh" "$url"
    else
        echo "Error: Folder '$1' not found in playlists.txt"
        exit 1
    fi
fi
