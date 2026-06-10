-- Global mic mute toggle
-- Binds F5 (the microphone key) to toggle microphone mute on/off
-- Shows a brief on-screen alert so you always know the state

hs.hotkey.bind({}, "f5", function()
    local device = hs.audiodevice.defaultInputDevice()
    if not device then
        hs.alert.show("No microphone found")
        return
    end

    local muted = device:inputMuted()
    device:setInputMuted(not muted)

    if muted then
        hs.alert.show("🎙️  Mic ON")
    else
        hs.alert.show("🔇  Mic MUTED")
    end
end)
