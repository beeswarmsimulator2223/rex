-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Stores.getAudioPlaybackStore.createVolumeStore
-- Decompile time: 1.82 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local Signals = require(MediaPlayback.Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed

return function() -- Line: 16; upvalues: createSignal (val), createComputed (val)
    local u2, u3 = createSignal(1)
    local u8, u9 = createSignal(u2(false))
    local u12 = createComputed(function(a1) -- Line: 20; upvalues: u2 (val)
        return (u2(a1)) <= 0
    end)

    return {
        getVolume = u2,
        setVolume = function(a1) -- Line: 24; upvalues: u3 (val); types: a1: number
            u3((math.clamp(a1, 0, 1)))
        end,
        getIsMuted = u12,
        mute = function() -- Line: 28; upvalues: u12 (val), u9 (val), u2 (val), u3 (val)
            if not u12(false) then
                u9(u2(false))
                u3(0)
            end
        end,
        unmute = function() -- Line: 35; upvalues: u12 (val), u3 (val), u8 (val)
            if u12(false) then
                u3(u8(false))
            end
        end,
    }
end