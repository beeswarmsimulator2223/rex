-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Hooks.useStopSongOnPageNavigation
-- Decompile time: 3.37 ms

local Songbird = script:FindFirstAncestor("Songbird")
local SignalsReact = require(Songbird.Parent.SignalsReact)
local MediaPlayback = require(Songbird.Parent.MediaPlayback)
local React = require(Songbird.Parent.React)
local getAudioPlaybackStore = MediaPlayback.getAudioPlaybackStore
local useEffect = React.useEffect
local useCallback = React.useCallback

return function(a1, a2)
    -- Line: 21
    -- upvalues: SignalsReact (val), getAudioPlaybackStore (val), useCallback (val), useEffect (val)
    -- types: a1: boolean, a2: function?
    local u5 = SignalsReact.useSignalState(getAudioPlaybackStore)
    local v1 = {u5, a2}
    local u11 = useCallback(
        function() -- Line: 24; upvalues: u5 (val), a2 (val)
            for i, j in u5.getPlayingAudioStores(false) do
                j.stop()
            end

            if a2 then
                a2()
            end
        end,
        v1
    )
    local v2 = {a1, u11}

    useEffect(
        function() -- Line: 33; upvalues: a1 (val), u11 (val)
            if not a1 then
                u11()
            end
        end,
        v2
    )

    v2 = {u11}
    useEffect(
        function() -- Line: 39; upvalues: u11 (val)
            return u11
        end,
        v2
    )
end