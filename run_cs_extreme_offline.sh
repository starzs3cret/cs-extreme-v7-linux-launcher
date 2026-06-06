#!/bin/bash

# Define the Wine Prefix where the game environment will be stored
export WINEPREFIX="$HOME/.wine_csxtreme"

# Path to the game directory and executable
GAME_DIR="$HOME/Downloads/Counter-Strike_Xtreme_V7_Final_Version/Counter Strike Extreme V7"
GAME_EXE="CS-Extreme V7.exe"

echo "=== Counter-Strike Extreme V7 Offline Launcher ==="
echo "Launching $GAME_EXE..."

# Move into the game directory before running so it can find its assets
cd "$GAME_DIR" || { echo "Error: Could not find game directory at $GAME_DIR"; exit 1; }

# Launch the game launcher without gamescope
wine "$GAME_EXE"
