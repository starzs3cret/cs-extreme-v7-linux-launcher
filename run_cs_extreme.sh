#!/bin/bash

# Define the Wine Prefix where the game environment will be stored
export WINEPREFIX="$HOME/.wine_csxtreme"

# Path to the game directory and executable
GAME_DIR="$HOME/Downloads/Counter-Strike_Xtreme_V7_Final_Version/Counter Strike Extreme V7"
GAME_EXE="CS-Extreme V7.exe"

echo "=== Counter-Strike Extreme V7 Setup Script ==="
echo "Initializing Wine prefix at $WINEPREFIX..."

# Install basic dependencies requested for the game
winetricks -q corefonts comctl32 comctl32ocx vb6run

echo "Installing Windows Media Player 10 bypass..."
# Force install wmp10. This skips the 64-bit architecture check and prevents
# the launcher from crashing when looking for wmp.dll
winetricks --force -q wmp10

echo "=== Setup Complete ==="
echo "Launching $GAME_EXE..."

# Move into the game directory before running so it can find its assets
cd "$GAME_DIR" || { echo "Error: Could not find game directory at $GAME_DIR"; exit 1; }

# Launch the game
gamescope -- mangohud wine "$GAME_EXE"
