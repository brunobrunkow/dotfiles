# Hammerspoon Configuration

This is a modular Hammerspoon configuration for macOS automation and window management.

## Structure

```
~/.hammerspoon/
├── init.lua                    # Main configuration file
├── modules/                    # Modular functionality
│   ├── app-toggle.lua         # Application toggle module
│   ├── window-management.lua  # Window positioning module
│   ├── media-controls.lua     # Volume via mouse buttons
│   ├── audio-toggle.lua       # Toggle between two audio output devices
│   ├── url-command.lua        # Run terminal commands with clipboard URL
│   └── key-forward.lua        # Forward a hotkey to a different keystroke
└── README.md                  # This file
```

## Features

### Application Toggle

Toggle applications with a single hotkey. If the app isn't running, it launches. If it's focused, it hides. If it's running but not focused, it brings it to front.

**Current bindings:**
- `Cmd+Space` - Toggle Ghostty terminal

### Window Management

Quickly position and resize windows using keyboard shortcuts.

**Window positioning hotkeys:**
- `Cmd+Option+Left Arrow` - Move window to left half of screen
- `Cmd+Option+Right Arrow` - Move window to right half of screen
- `Cmd+Option+Up Arrow` - Maximize window to full screen
- `Cmd+Option+Down Arrow` - Center window on screen (70% of screen size)

**Quarter-screen positioning hotkeys:**
- `Cmd+Option+U` - Move window to top-left quarter
- `Cmd+Option+I` - Move window to top-right quarter
- `Cmd+Option+N` - Move window to bottom-left quarter
- `Cmd+Option+M` - Move window to bottom-right quarter

**Window swapping:**
- `Cmd+Option+Shift+K` - Swap focused window with left neighbor
- `Cmd+Option+Shift+O` - Swap focused window with above neighbor
- `Cmd+Option+Shift+L` - Swap focused window with below neighbor
- `Cmd+Option+Shift+Ö` - Swap focused window with right neighbor

**Multi-display hotkeys:**
- `Cmd+Option+Ctrl+Left Arrow` - Move window to left display
- `Cmd+Option+Ctrl+Right Arrow` - Move window to right display

Note: `window-management.lua` also provides `bindVimFocusHotkeys()` (focus
navigation on K/O/L/Ö), but it is currently not bound in `init.lua`.

### Media Controls

Control system volume using mouse buttons (native macOS volume step).

**Volume control:**
- `Mouse Button 4` (side button) - Volume down
- `Mouse Button 5` (side button) - Volume up

### Audio Output Toggle

Toggle between two audio output devices (speakers / USB audio).

**Bindings:**
- `Cmd+Shift+A` - Toggle between "MacBook Air-Lautsprecher" and "KT USB Audio"

### URL Commands

Run a terminal command in Ghostty with the clipboard contents as argument.
Used for yt-dlp downloads (requires `yt-dlp` + `ffmpeg` via Homebrew).

**Bindings:**
- `Cmd+Shift+U` - Download audio from clipboard URL (m4a/AAC 192k, into `~/Downloads`)
- `Cmd+Shift+V` - Download video from clipboard URL (into `~/Downloads`)

### Key Forwarding

Forward a hotkey to a different keystroke, for applications that refuse a
key combination (e.g. Firefox records the character "@" instead of the
physical key on a German layout).

**Bindings:**
- `Cmd+Option+L` - Forwards `Cmd+Ctrl+L` to Firefox only (used by the EAG extension)

### System Hotkeys

- `Ctrl+Option+Cmd+B` - Sleep Mac
- `Cmd+Option+Shift+R` - Reload Hammerspoon configuration

## Usage

### Adding Application Hotkeys

To add a new application hotkey, edit `init.lua` and add a line under the "Application Hotkeys" section:

```lua
appToggle.bindToggle({"cmd", "shift"}, "b", "Safari")
```

This binds `Cmd+Shift+B` to toggle Safari.

### Adding Custom Modules

1. Create a new `.lua` file in the `modules/` directory
2. Define your module as a table with functions
3. Return the module table at the end of the file
4. Load it in `init.lua` with `require("modules.your-module")`

Example module structure:

```lua
-- modules/example.lua
local M = {}

function M.someFunction()
    -- Your code here
end

return M
```

Then in `init.lua`:

```lua
local example = require("modules.example")
example.someFunction()
```

## Modules

### app-toggle.lua

Provides functionality to toggle application visibility.

**Functions:**
- `createToggle(appName)` - Creates a toggle function for an application
- `bindToggle(modifiers, key, appName)` - Binds a hotkey to toggle an application

**Example:**

```lua
local appToggle = require("modules.app-toggle")

-- Create a toggle function
local toggleSafari = appToggle.createToggle("Safari")

-- Or bind directly to a hotkey
appToggle.bindToggle({"cmd", "shift"}, "b", "Safari")
```

### window-management.lua

Provides window positioning, resizing, and focus navigation functionality.

**Functions:**
- `moveToLeft()` - Moves focused window to left half of screen
- `moveToRight()` - Moves focused window to right half of screen
- `maximize()` - Maximizes focused window to full screen
- `center()` - Centers focused window at 70% screen size
- `moveToTopLeft()` - Moves focused window to top-left quarter of screen
- `moveToTopRight()` - Moves focused window to top-right quarter of screen
- `moveToBottomLeft()` - Moves focused window to bottom-left quarter of screen
- `moveToBottomRight()` - Moves focused window to bottom-right quarter of screen
- `focusWindowLeft()` - Focuses the window to the left
- `focusWindowDown()` - Focuses the window below
- `focusWindowUp()` - Focuses the window above
- `focusWindowRight()` - Focuses the window to the right
- `swapWindowLeft()` - Swaps focused window with left neighbor
- `swapWindowDown()` - Swaps focused window with below neighbor
- `swapWindowUp()` - Swaps focused window with above neighbor
- `swapWindowRight()` - Swaps focused window with right neighbor
- `moveToLeftDisplay()` - Moves focused window to the display on the left (west)
- `moveToRightDisplay()` - Moves focused window to the display on the right (east)
- `bindHotkeys(modifiers)` - Binds window positioning to arrow keys
- `bindQuarterScreenHotkeys(modifiers)` - Binds quarter-screen positioning to U/I/N/M keys
- `bindVimFocusHotkeys(modifiers)` - Binds Vim-style focus navigation to K/O/L/Ö keys (currently unbound)
- `bindWindowSwapHotkeys(modifiers)` - Binds window swapping to K/O/L/Ö keys
- `bindMultiDisplayHotkeys(modifiers)` - Binds multi-display functions to arrow keys

**Example:**

```lua
local windowMgmt = require("modules.window-management")

-- Bind all hotkeys with Cmd+Option
windowMgmt.bindHotkeys({"cmd", "alt"})

-- Bind quarter-screen hotkeys with Cmd+Option
windowMgmt.bindQuarterScreenHotkeys({"cmd", "alt"})

-- Bind window swapping with Cmd+Option+Shift (K/O/L/Ö)
windowMgmt.bindWindowSwapHotkeys({"cmd", "alt", "shift"})

-- Bind multi-display hotkeys with Cmd+Option+Ctrl
windowMgmt.bindMultiDisplayHotkeys({"cmd", "alt", "ctrl"})

-- Or call individual functions
windowMgmt.moveToLeft()
windowMgmt.maximize()
windowMgmt.moveToTopLeft()
windowMgmt.swapWindowLeft()
windowMgmt.moveToLeftDisplay()
```

### media-controls.lua

Provides volume control via mouse buttons.

**Functions:**
- `volumeUp()` - Increases system volume (native macOS volume step)
- `volumeDown()` - Decreases system volume (native macOS volume step)
- `bindMouseButtons()` - Binds mouse buttons 4 and 5 to volume controls

**Example:**

```lua
local mediaControls = require("modules.media-controls")

-- Bind mouse buttons to volume controls
mediaControls.bindMouseButtons()

-- Or call volume functions directly
mediaControls.volumeUp()
mediaControls.volumeDown()
```

### audio-toggle.lua

Toggles between two audio output devices.

**Functions:**
- `toggle(device1, device2)` - Switches the default output device to the other of the two
- `bindHotkey(modifiers, key, device1, device2)` - Binds a hotkey to the toggle

**Example:**

```lua
local audioToggle = require("modules.audio-toggle")

audioToggle.bindHotkey({"cmd", "shift"}, "A", "MacBook Air-Lautsprecher", "KT USB Audio")
```

### url-command.lua

Runs a terminal command in Ghostty with the clipboard contents injected.

**Functions:**
- `runInGhostty(commandTemplate)` - Opens a new Ghostty tab and runs the command (`%s` = clipboard)
- `bindHotkey(modifiers, key, commandTemplate)` - Binds a hotkey to the command

**Example:**

```lua
local urlCommand = require("modules.url-command")

urlCommand.bindHotkey({"cmd", "shift"}, "U", "yt-dlp -x '%s'")
```

### key-forward.lua

Forwards a hotkey to a different keystroke, optionally only for a specific
frontmost application and with a delay (so the triggering modifiers are
released before the forwarded keystroke is sent).

**Functions:**
- `createForward(targetModifiers, targetKey, appFilter, delay)` - Creates the forward function
- `bindForward(modifiers, key, targetModifiers, targetKey, appFilter, delay)` - Binds the forward

**Example:**

```lua
local keyForward = require("modules.key-forward")

-- Cmd+Option+L sends Cmd+Ctrl+L, but only when Firefox is frontmost
keyForward.bindForward({"cmd", "alt"}, "l", {"cmd", "ctrl"}, "l", "Firefox", 0.1)
```

## Resources

- [Hammerspoon Documentation](https://www.hammerspoon.org/docs/)
- [Hammerspoon API Reference](https://www.hammerspoon.org/docs/index.html)
- [Hammerspoon Getting Started](https://www.hammerspoon.org/go/)

## Notes

- Configuration changes require a reload to take effect (use `Cmd+Option+Shift+R`)
- Window animations are enabled with a 0.2 second duration (default)
- A notification is shown when the configuration loads successfully
