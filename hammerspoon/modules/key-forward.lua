-- key-forward.lua
-- Module for forwarding one hotkey to a different keystroke
--
-- Needed where an application refuses a key combination. Example: Firefox does
-- not accept cmd+opt+L as an extension shortcut, because Option+L produces a
-- character ("@" on a German layout) and Firefox records the character instead
-- of the physical key. The comfortable gesture is bound here instead, and this
-- module sends the combination the target application does accept.

local M = {}

--- Creates a function that sends a keystroke to the frontmost application
-- @param targetModifiers table Modifiers to send (e.g., {"cmd", "ctrl"})
-- @param targetKey string Key to send (e.g., "l")
-- @param appFilter string|nil Only forward if this app is frontmost (substring match)
-- @param delay number|nil Seconds to wait before sending (default 0)
-- @return function A function that sends the keystroke
function M.createForward(targetModifiers, targetKey, appFilter, delay)
    return function()
        if appFilter then
            local app = hs.application.frontmostApplication()
            local name = app and app:name() or ""

            -- Keep the keystroke out of every other application
            if not name:find(appFilter, 1, true) then
                return
            end
        end

        local function send()
            hs.eventtap.keyStroke(targetModifiers, targetKey)
        end

        -- A hotkey fires on key down, so the triggering modifiers are still
        -- held. Sending immediately would yield their combination plus the
        -- remaining physical ones; waiting lets the fingers release first.
        if delay and delay > 0 then
            hs.timer.doAfter(delay, send)
        else
            send()
        end
    end
end

--- Binds a hotkey that forwards to another keystroke
-- @param modifiers table Modifiers to listen for (e.g., {"cmd", "alt"})
-- @param key string Key to listen for (e.g., "l")
-- @param targetModifiers table Modifiers to send
-- @param targetKey string Key to send
-- @param appFilter string|nil Only forward if this app is frontmost
-- @param delay number|nil Seconds to wait before sending
-- @return hotkey The created hotkey object
function M.bindForward(modifiers, key, targetModifiers, targetKey, appFilter, delay)
    return hs.hotkey.bind(
        modifiers,
        key,
        M.createForward(targetModifiers, targetKey, appFilter, delay)
    )
end

return M
