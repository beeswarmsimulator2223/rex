-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Stores.getAudioPlaybackStore.createPlaylistStore
-- Decompile time: 1.75 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local Signals = require(MediaPlayback.Parent.Signals)

require(MediaPlayback.Stores.getAudioPlaybackStore.types)

local createSignal = Signals.createSignal

return function() -- Line: 9; upvalues: createSignal (val)
    local u2, u3 = createSignal({})
    local u6, u7 = createSignal({})

    local function getRelativeIndex(a1, a2) -- Line: 13; upvalues: u6 (val), u2 (val); types: a2: number
        local v1 = (u6(false))[tostring(a1)]

        if v1 then
            return u2(false)[v1 + a2]
        end

        return nil
    end

    return {
        get = u2,
        set = function(a1) -- Line: 22; upvalues: u3 (val), u7 (val); types: a1: table
            u3(a1)

            local v1 = {}

            for i, j in a1 do
                v1[tostring(j)] = i
            end

            u7(v1)
        end,
        getNext = function(a1) -- Line: 32; upvalues: u6 (val), u2 (val)
            local v1 = (u6(false))[tostring(a1)]

            if v1 then
                return (u2(false))[v1 + 1]
            end

            return nil
        end,
        getPrev = function(a1) -- Line: 36; upvalues: u6 (val), u2 (val)
            local v1 = (u6(false))[tostring(a1)]

            if v1 then
                return (u2(false))[v1 + -1]
            end

            return nil
        end,
    }
end