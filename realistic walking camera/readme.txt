================================================================================
 REALISTIC WALKING CAMERA v2.0
 by russozl
================================================================================

INSTALLATION
================================================================================

1. Copy the entire "Realistic Walking Camera" folder to:
   [Assetto Corsa install]/apps/lua/

   Example:
   C:\Program Files (x86)\Steam\steamapps\common\assettocorsa\apps\lua\Realistic Walking Camera\

2. Make sure the folder contains:
   - realistic walking camera.lua (main script)
   - manifest.ini
   - icon.png

3. Launch Assetto Corsa via Content Manager

4. Enable the app: Settings > CSP > Lua Apps > Realistic Walking Camera

5. The app will automatically download required assets (models, animations)
   on first launch. This requires an internet connection.

REQUIREMENTS
================================================================================

  - Assetto Corsa (Steam version)
  - Custom Shaders Patch (CSP) - latest stable recommended
  - Content Manager (recommended)
  - Steam must be running
  - Internet connection (for first launch)

HOW TO USE
================================================================================

BASIC CONTROLS:
  E         - Exit/Enter car (car must be stopped or very slow)
  WASD      - Move (walk)
  Shift     - Run
  Ctrl      - Crouch
  T         - Toggle third-person camera
  Q         - Toggle flashlight
  Mouse     - Look around (hold right-click)
  Scroll    - Zoom in/out

THIRD-PERSON MODE:
  Press T to switch to third-person view. The camera will follow behind
  your CJ character. FOV automatically sets to 76 degrees for optimal
  framing. All camera effects (shake, sway) are applied to the character
  body, giving a smooth cinematic experience.

MULTIPLAYER:
  When you exit your car on an online server, other players with the
  same version of RWC will see your walking character.

  See STICKMAN_SERVER_GUIDE.txt for detailed multiplayer setup.

SETTINGS:
  Open the app window in-game to access all settings:
  - Movement: speed, run multiplier, crouch
  - Camera: sensitivity, eye height, head bob, sway
  - Stickman: model, animations, third-person options
  - Keybinds: rebind any control
  - View & FOV: zoom, distortion, stabilization
  - Blur / DOF: depth of field settings

TROUBLESHOOTING
================================================================================

APP DOES NOT APPEAR:
  - Make sure CSP is installed and up to date
  - Check that the app is enabled in Content Manager Lua Apps settings
  - Verify the folder structure is correct

CHARACTER MODEL NOT VISIBLE:
  - Enable "Use Advanced Animation" in Stickman settings
  - Check your internet connection on first launch
  - Make sure Steam is running

CONTROLS NOT WORKING:
  - Make sure the app window is visible (not minimized)
  - Check keybind settings - keys may have been remapped
  - The car must be nearly stopped to exit (default: under 5 km/h)

================================================================================
 For support, contact russozl
================================================================================
