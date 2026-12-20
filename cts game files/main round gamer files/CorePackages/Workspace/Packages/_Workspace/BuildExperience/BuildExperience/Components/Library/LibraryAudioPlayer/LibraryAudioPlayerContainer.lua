-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryAudioPlayer.LibraryAudioPlayerContainer
-- Decompile time: 0.80 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local React = require(BuildExperience.Parent.React)
local LibraryAudioPlayerView = require(script.Parent.LibraryAudioPlayerView)
local useLibraryAudioPlayerViewModel = require(script.Parent.useLibraryAudioPlayerViewModel)

return function(a1)
    -- Line: 6
    -- upvalues: useLibraryAudioPlayerViewModel (val), React (val), LibraryAudioPlayerView (val)
    return React.createElement(LibraryAudioPlayerView, (useLibraryAudioPlayerViewModel(a1)))
end