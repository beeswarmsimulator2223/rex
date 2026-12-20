-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Hooks.useAudioStore
-- Decompile time: 1.43 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local React = require(MediaPlayback.Parent.React)

require(MediaPlayback.Stores.getAudioPlaybackStore.types)

local getAudioPlaybackStore = require(MediaPlayback.Stores.getAudioPlaybackStore)
local useEffect = React.useEffect
local useMemo = React.useMemo

return function(a1, a2)
    -- Line: 11
    -- upvalues: useMemo (val), getAudioPlaybackStore (val), useEffect (val)
    -- types: a2: boolean?
    local u2 = a1 or "-1"
    local v1 = {u2, a2}
    local v2 = useMemo(
        function() -- Line: 14; upvalues: getAudioPlaybackStore (upval), u2 (val), a2 (val)
            return getAudioPlaybackStore(false).getOrCreateAudioStore(u2, a2)
        end,
        v1
    )
    local v3 = {u2, a2}

    useEffect(
        function() -- Line: 19; upvalues: getAudioPlaybackStore (upval), u2 (val), a2 (val)
            return function() -- Line: 20; upvalues: getAudioPlaybackStore (upval), u2 (upval), a2 (upval)
                getAudioPlaybackStore(false).destroyAudioStore(u2, a2)
            end
        end,
        v3
    )

    return v2
end