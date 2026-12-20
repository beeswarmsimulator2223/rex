-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Hooks.useLazyFmod
-- Decompile time: 1.18 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local React = require(MediaPlayback.Parent.React)
local enableAudioPlaybackInApp = require(MediaPlayback.Common.enableAudioPlaybackInApp)
local useEffect = React.useEffect
local u19 = game:DefineFastInt("InitializeFmodMsDelay", 0)

return function() -- Line: 24; upvalues: useEffect (val), u19 (val), enableAudioPlaybackInApp (val)
    useEffect(
        function() -- Line: 25; upvalues: u19 (upval), enableAudioPlaybackInApp (upval)
            task.delay(
                u19 / 1000,
                function() -- Line: 26; upvalues: enableAudioPlaybackInApp (upval)
                    enableAudioPlaybackInApp()
                end
            )
        end,
        {}
    )
end