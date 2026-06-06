# Counter-Strike Extreme V7 Linux Launcher

This repository contains launcher scripts tailored to run **Counter-Strike Extreme V7** on Linux using Wine, Gamescope, and MangoHud. It specifically fixes issues with child processes and OpenGL rendering.

## Requirements
* `wine`
* `winetricks`
* `gamescope`
* `mangohud`

### Wine Sub-components (Installed automatically via winetricks)
* `corefonts` (Microsoft Core Fonts)
* `comctl32` (Common Controls)
* `comctl32ocx` (Common Controls OCX)
* `vb6run` (Visual Basic 6 Runtime)
* `wmp10` (Windows Media Player 10 - essential for launcher bypass)

## Installation

1. **Download the Game**
   Download the original game files from the link below:
   [Download Counter-Strike Extreme V7](https://cloud-sani.chaco-temperature.ts.net/index.php/s/6GFXrsARE7EPLEd)

2. **Extract**
   Extract the downloaded archive so that you have a folder exactly named `Counter Strike Extreme V7` next to these scripts.

3. **Initial Setup (Run Once)**
   Run the initial setup script to create the Wine environment and install necessary dependencies (like Windows Media Player, which prevents launcher crashes).
   ```bash
   ./run_cs_extreme.sh
   ```

4. **Select Your Mod**
   Run the offline launcher to select which game mode you want to play (e.g., Zombie Mode, Normal, etc.).
   ```bash
   ./run_cs_extreme_offline.sh
   ```
   *Note: Close the launcher window after it sets up the files. The game may fail to open directly from this launcher on Linux.*

5. **Play the Game**
   Run the direct script to launch the game using Gamescope (1080p 144Hz) and MangoHud.
   ```bash
   ./run_czero_direct.sh
   ```
