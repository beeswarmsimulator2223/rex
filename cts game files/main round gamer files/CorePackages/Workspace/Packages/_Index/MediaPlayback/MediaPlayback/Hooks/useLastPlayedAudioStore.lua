-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Hooks.useLastPlayedAudioStore
-- Decompile time: 1.03 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local SignalsReact = require(MediaPlayback.Parent.SignalsReact)

require(MediaPlayback.Stores.getAudioPlaybackStore.types)

local getAudioPlaybackStore = require(MediaPlayback.Stores.getAudioPlaybackStore)
local useAudioStore = require(MediaPlayback.Hooks.useAudioStore)
local useSignalState = SignalsReact.useSignalState

return function() -- Line: 11; upvalues: useSignalState (val), getAudioPlaybackStore (val), useAudioStore (val)
    local v1 = useSignalState((useSignalState(getAudioPlaybackStore)).getLastPlayedAudioStore)
    return useAudioStore(if not v1 then nil else v1.assetId, if not v1 then nil else v1.usePreview)
end