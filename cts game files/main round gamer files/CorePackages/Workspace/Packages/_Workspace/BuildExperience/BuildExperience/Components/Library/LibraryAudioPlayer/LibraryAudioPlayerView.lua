-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryAudioPlayer.LibraryAudioPlayerView
-- Decompile time: 1.55 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local LibraryAudioPlayerContentView = require(script.Parent.LibraryAudioPlayerContentView)

return function(a1) -- Line: 10; upvalues: Foundation (val), React (val), LibraryAudioPlayerContentView (val)
    local v1 = Foundation.Hooks.useScaledValue(168)

    if a1.status == "Failed" then
        return React.createElement(
            Foundation.Text,
            {tag = "auto-xy text-body-medium content-default", Text = a1.unavailableText}
        )
    end

    if a1.status ~= "Ready" then
        return React.createElement(
            Foundation.Skeleton,
            {
                testId = "Library.Preview.SoundLoading",
                Size = UDim2.fromOffset(v1, v1),
                radius = Foundation.Enums.Radius.Medium,
            }
        )
    end

    return React.createElement(
        LibraryAudioPlayerContentView,
        {
            isCompact = a1.isCompact,
            title = a1.title,
            artist = a1.artist,
            isPlaying = a1.isPlaying,
            elapsed = a1.elapsed,
            progress = a1.progress,
            duration = a1.duration,
            onTogglePlayback = a1.onTogglePlayback,
            onSeek = a1.onSeek,
            onSeekStarted = a1.onSeekStarted,
            onSeekEnded = a1.onSeekEnded,
            scrubWithPointer = a1.scrubWithPointer,
        }
    )
end