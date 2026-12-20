-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Stores.getAudioPlaybackStore.createAudioSystem
-- Decompile time: 2.16 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local CoreGui = game:GetService("CoreGui")
local assetIdAsContent = require(MediaPlayback.Common.assetIdAsContent)
local getFFlagAudioPreviewLua = require(MediaPlayback.Flags.getFFlagAudioPreviewLua)

local function getOrCreateInstances(a1) -- Line: 15; types: a1: userdata
    local AudioPlayback = a1:FindFirstChild("AudioPlayback")
    local AudioDeviceOutput = if not AudioPlayback then
        nil
    else
        AudioPlayback:FindFirstChildWhichIsA("AudioDeviceOutput")

    if AudioPlayback and AudioDeviceOutput then
        return {container = AudioPlayback, audioOutput = AudioDeviceOutput}
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "AudioPlayback"
    local AudioDeviceOutput_2 = Instance.new("AudioDeviceOutput")
    AudioDeviceOutput_2.Parent = Folder
    Folder.Parent = a1

    return {container = Folder, audioOutput = AudioDeviceOutput_2}
end

return function(a1, a2)
    -- Line: 43
    -- upvalues: getOrCreateInstances (val), CoreGui (val), assetIdAsContent (val), getFFlagAudioPreviewLua (val)
    -- types: a2: boolean?
    local u4 = getOrCreateInstances(CoreGui)
    local AudioPlayer = Instance.new("AudioPlayer")
    AudioPlayer.Asset = assetIdAsContent(a1)
    AudioPlayer.Name = ("AudioPlayer_%*"):format(AudioPlayer.Asset)

    if getFFlagAudioPreviewLua() and a2 then
        AudioPlayer.AssetRepresentation = Enum.AssetRepresentation.ShortPreview
    end

    AudioPlayer.Parent = u4.container
    AudioPlayer.PlaybackSpeed = 0

    AudioPlayer:Play()

    local Wire = Instance.new("Wire")
    Wire.SourceInstance = AudioPlayer
    Wire.TargetInstance = u4.audioOutput
    Wire.Parent = AudioPlayer

    return {
        audioPlayer = AudioPlayer,
        destroy = function() -- Line: 78; upvalues: AudioPlayer (val), u4 (val)
            AudioPlayer:Destroy()

            if not u4.container:FindFirstChildWhichIsA("AudioPlayer") then
                u4.container:Destroy()
            end
        end,
    }
end