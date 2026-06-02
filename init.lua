-- Define the key bindings for media controls
local heldKeyBinds = {
    {key = "F17", modifiers = {}, functionToCall = function()
        local device = hs.audiodevice.defaultOutputDevice()
        device:setMuted(false)
        local newVolume = math.max(0, device:volume() - 5)
        device:setVolume(newVolume)
        hs.alert.closeAll(0)
        hs.alert.show("Volume Down: " .. math.floor(newVolume) .. "%")
    end},
    {key = "F18", modifiers = {}, functionToCall = function()
        local device = hs.audiodevice.defaultOutputDevice()
        device:setMuted(false)
        local newVolume = math.min(100, device:volume() + 5)
        device:setVolume(newVolume)
        hs.alert.closeAll(0)
        hs.alert.show("Volume Up: " .. math.floor(newVolume) .. "%")
    end},
    -- Adding Shift + F17 for reducing volume by 1 unit
    {key = "F17", modifiers = {"shift"}, functionToCall = function()
        local device = hs.audiodevice.defaultOutputDevice()
        device:setMuted(false)
        local newVolume = math.max(0, device:volume() - 1)
        device:setVolume(newVolume)
        hs.alert.closeAll(0)
        hs.alert.show("Fine Volume Down: " .. math.floor(newVolume) .. "%")
    end},
    -- Adding Shift + F18 for increasing volume by 1 unit
    {key = "F18", modifiers = {"shift"}, functionToCall = function()
        local device = hs.audiodevice.defaultOutputDevice()
        device:setMuted(false)
        local newVolume = math.min(100, device:volume() + 1)
        device:setVolume(newVolume)
        hs.alert.closeAll(0)
        hs.alert.show("Fine Volume Up: " .. math.floor(newVolume) .. "%")
    end},
}

local keyBinds = {
    {key = "F16", modifiers = {}, functionToCall = function()
        local device = hs.audiodevice.defaultOutputDevice()
        device:setMuted(not device:muted())
        hs.alert.closeAll(0)
        hs.alert.show("Mute: " .. (device:muted() and "On" or "Off"))
    end},
}

-- Function to create a repeating action while the key is held down
local function repeatWhileHeld(modifiers, key, action)
    local timer = nil

    hs.hotkey.bind(modifiers, key, function()
        timer = hs.timer.doEvery(0.1, action)
        action() -- Call the action immediately on key press
    end, function()
        if timer then timer:stop() end
    end)
end

-- Bind the keys
for _, bind in ipairs(heldKeyBinds) do
    repeatWhileHeld(bind.modifiers, bind.key, bind.functionToCall)
end

for _, bind in ipairs(keyBinds) do
    hs.hotkey.bind(bind.modifiers, bind.key, bind.functionToCall)
end

hs.alert.show("Hammerspoon config loaded")
