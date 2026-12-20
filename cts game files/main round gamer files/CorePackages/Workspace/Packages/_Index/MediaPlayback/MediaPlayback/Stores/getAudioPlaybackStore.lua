-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Stores.getAudioPlaybackStore
-- Decompile time: 0.52 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local Signals = require(MediaPlayback.Parent.Signals)

require(script.types)

return Signals.createComputed((require(script.createAudioPlaybackStore)))