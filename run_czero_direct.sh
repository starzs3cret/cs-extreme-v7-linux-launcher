#!/bin/bash

# Define the Wine Prefix where the game environment will be stored
export WINEPREFIX="$HOME/.wine_csxtreme"

# Path to the game directory and executable
GAME_DIR="$HOME/Downloads/Counter-Strike_Xtreme_V7_Final_Version/Counter Strike Extreme V7"
GAME_EXE="czero.exe"

echo "=== Counter-Strike Condition Zero Direct Offline Launcher ==="
echo "Launching $GAME_EXE directly with OpenGL..."

# Move into the game directory before running so it can find its assets
cd "$GAME_DIR" || { echo "Error: Could not find game directory at $GAME_DIR"; exit 1; }

# Launch the game directly, bypassing the launcher
# Added -gl to force OpenGL rendering and configured gamescope/mangohud for 1080p 144Hz
gamescope -W 1920 -H 1080 -w 1920 -h 1080 -r 144 -f -- env MANGOHUD_CONFIG="fps_limit=144" mangohud wine "$GAME_EXE" -steam -game czero -appid 80 -gl -window -w 1920 -h 1080 -noipx -nojoy -noforcemspd -noforcemparms -noforcemaccel -zone 5120 -num_edicts 5120 -heapsize 524288 -preload 1 -32bpp +maxplayers 32
