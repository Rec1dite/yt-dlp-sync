# yt-dlp sync
> A simple script for syncing your YouTube Music playlists with local folders
> (saved as .m4a files with full metadata & thumbnails)

## Required Pre-installation
- yt-dlp (Make sure it's the latest version)
- ffmpeg

## Setup
Extract zip file to folder. Populate `playlists.txt` with entries of the following format (one per line):
```
folderName https://music.youtube.com/playlist?list=XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
```
(`folderName` can be anything you'd like, no spaces)

> Note: The playlist URL above must be set to 'Public' or 'Unlisted' in YouTube Music

Make sure your scripts are executable:
```sh
chmod +x dl.sh sync.sh
```

## Running

### Synchronize single playlist/folder
```sh
./sync folderName
```

### Synchronize all playlists/folders
```sh
./sync all
```