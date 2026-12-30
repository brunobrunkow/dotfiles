-- ~/.hammerspoon/init.lua
-- Hammerspoon Configuration

--------------------------------------------------------------------------------
-- Configuration
--------------------------------------------------------------------------------

hs.window.animationDuration = 0.2
hs.notify.new({title="Hammerspoon", informativeText="Config loaded"}):send()

--------------------------------------------------------------------------------
-- Load Modules
--------------------------------------------------------------------------------

local appToggle = require("modules.app-toggle")
local windowMgmt = require("modules.window-management")
local mediaControls = require("modules.media-controls")
local urlCommand = require("modules.url-command")
local audioToggle = require("modules.audio-toggle")
local keyForward = require("modules.key-forward")

--------------------------------------------------------------------------------
-- Application Hotkeys
--------------------------------------------------------------------------------

-- Cmd+Space: Toggle Ghostty terminal
appToggle.bindToggle({"cmd"}, "space", "Ghostty")

--------------------------------------------------------------------------------
-- Window Management Hotkeys
--------------------------------------------------------------------------------

local winMod = {"cmd", "alt"}

-- Arrow keys: half-screen positioning + maximize + center
windowMgmt.bindHotkeys(winMod)

-- U/I/N/M: quarter-screen positioning
windowMgmt.bindQuarterScreenHotkeys(winMod)

-- Ctrl+Arrow: move window between displays
windowMgmt.bindMultiDisplayHotkeys({"cmd", "alt", "ctrl"})

-- Shift+K/O/L/Ö: swap windows
windowMgmt.bindWindowSwapHotkeys({"cmd", "alt", "shift"})

--------------------------------------------------------------------------------
-- Media Controls
--------------------------------------------------------------------------------

-- Mouse buttons 4/5: volume control
mediaControls.bindMouseButtons()

-- Cmd+Shift+A: Toggle audio output device
audioToggle.bindHotkey({"cmd", "shift"}, "A", "MacBook Air-Lautsprecher", "KT USB Audio")

--------------------------------------------------------------------------------
-- URL Commands
--------------------------------------------------------------------------------

-- Cmd+Shift+U: Download audio from clipboard URL
-- Always outputs .m4a (AAC 192k); AAC sources are copied, Opus sources transcoded once
urlCommand.bindHotkey({"cmd", "shift"}, "U",
    "cd ~/Downloads && yt-dlp -x --audio-format m4a --audio-quality 192 --convert-thumbnails jpg --embed-thumbnail --embed-metadata --cookies-from-browser firefox -o '%%(album)s/%%(playlist_index&{:02d}. |)s%%(title)s.%%(ext)s' '%s'")

-- Cmd+Shift+V: Download video from clipboard URL
urlCommand.bindHotkey({"cmd", "shift"}, "V",
    "cd ~/Downloads && yt-dlp --cookies-from-browser firefox -o '%%(title)s.%%(ext)s' '%s'")

--------------------------------------------------------------------------------
-- Tastenweiterleitung
--------------------------------------------------------------------------------

-- cmd+alt+L ist auf deutscher Tastatur der Griff "cmd opt @". Firefox nimmt
-- dieses Kuerzel fuer Erweiterungen aber nicht an: Option+L erzeugt "@", und
-- Firefox merkt sich das Zeichen statt der Taste. Die Erweiterung EAG hoert
-- deshalb auf ctrl+cmd+L; hier haengt der bequeme Griff und schickt das weiter.
-- Nur wenn Firefox vorne ist, sonst passiert nichts. Die 0.1 s Verzoegerung
-- sind noetig: der Hotkey feuert beim Druecken, dann liegen cmd und opt noch
-- auf der Tastatur und das gesendete Kuerzel waere ctrl+cmd+opt+L.
keyForward.bindForward({"cmd", "alt"}, "l", {"cmd", "ctrl"}, "l", "Firefox", 0.1)

--------------------------------------------------------------------------------
-- System Hotkeys
--------------------------------------------------------------------------------

-- Ctrl+Option+Cmd+B: Sleep Mac
hs.hotkey.bind({"ctrl", "alt", "cmd"}, "B", hs.caffeinate.systemSleep)

-- Cmd+Option+Shift+R: Reload config
hs.hotkey.bind({"cmd", "alt", "shift"}, "R", hs.reload)

--------------------------------------------------------------------------------
-- Initialization Complete
--------------------------------------------------------------------------------

print("Hammerspoon configuration loaded successfully")
