-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Stores.getAudioPlaybackStore.createConsumerCounterStore
-- Decompile time: 2.22 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local Cryo = require(MediaPlayback.Parent.Cryo)
local Signals = require(MediaPlayback.Parent.Signals)

return function() -- Line: 19; upvalues: Signals (val), Cryo (val)
    local v1, u4 = Signals.createSignal({})
    return {
        subscribe = function(a1) -- Line: 22; upvalues: u4 (val), Cryo (upval); types: a1: string
            u4(function(a1_2) -- Line: 23; upvalues: a1 (val), Cryo (upval)
                local v1 = a1_2[a1] or 0
                local join = Cryo.Dictionary.join
                local v2 = {}
                v2[a1] = v1 + 1

                return join(a1_2, v2)
            end)
        end,
        unsubscribe = function(a1) -- Line: 31; upvalues: u4 (val), Cryo (upval); types: a1: string
            local u1 = nil
            u4(function(a1_2) -- Line: 34; upvalues: a1 (val), u1 (ref), Cryo (upval)
                u1 = math.max(0, (a1_2[a1] or 0) - 1)
                local join = Cryo.Dictionary.join
                local v1 = {}
                v1[a1] = if not (u1 > 0) then Cryo.None else u1

                return join(a1_2, v1)
            end)

            return u1
        end,
        getConsumerCounts = v1,
    }
end