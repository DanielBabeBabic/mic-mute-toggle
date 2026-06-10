# mic-mute-toggle

Rebinds the F5 microphone key on macOS from dictation to a global mic mute toggle.

Shows a brief overlay (`🎙️ Mic ON` / `🔇 Mic MUTED`) on every toggle so you always know your state.

## Setup

1. Install [Hammerspoon](https://www.hammerspoon.org/)
2. Copy `init.lua` into `~/.hammerspoon/init.lua`
3. Open Hammerspoon → grant Accessibility permission
4. Disable the dictation shortcut: **System Settings → Keyboard → Dictation → Shortcut → Off**
5. Reload Hammerspoon config

## How it works

Hammerspoon intercepts the F5 keypress before macOS sees it, then mutes or unmutes `AVAudioDevice.defaultInputDevice` and shows a brief on-screen overlay.
