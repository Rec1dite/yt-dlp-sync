#!/bin/bash

# > Download a given playlist URL into the current folder
# > Records the previous downloads as dl.txt, so existing songs are skipped

# Get playlist URL
if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <playlist_url>"
  exit 1
fi

PLAYLIST_URL="$1"

echo -e "\n\n[dl] ---------- STARTING DL: $(date '+%Y-%m-%d %H:%M:%S') ----------\n" >> log.txt
yt-dlp "$PLAYLIST_URL" -f 'bestaudio[ext=m4a]' --downloader aria2c --throttled-rate 100K --add-metadata --embed-thumbnail --color always --download-archive dl.txt 2>&1 | tee >(grep --line-buffered -E '^.{0,10}(ERROR:|\[download\])' >> log.txt)
echo -e "\n[dl] ---------- COMPLETED DL: $(date '+%Y-%m-%d %H:%M:%S') ----------\n\n" >> log.txt