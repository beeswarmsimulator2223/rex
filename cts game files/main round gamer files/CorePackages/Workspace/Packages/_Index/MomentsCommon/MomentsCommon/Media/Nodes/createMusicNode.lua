-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Nodes.createMusicNode
-- Decompile time: 4.16 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
require(MomentsCommon.Media.MediaTypes)
require(MomentsCommon.Media.mediaNodeRegistry)

local function toAssetUri(a1) -- Line: 76
    if typeof(a1) == "string" and string.find(a1, "://") ~= nil then
        return a1
    end

    return (("rbxassetid://%*"):format(a1))
end

return {
    kind = "music",
    create = function(a1, a2) -- Line: 83
        local parent = a1.parent
        assert(parent ~= nil, "createMusicNode: spec.parent (the item media folder) is required")

        local assetId = a1.assetId
        local v1 = if typeof(assetId) ~= "string" then
            ("rbxassetid://%*"):format(assetId)
        else
            if string.find(assetId, "://") == nil then
                ("rbxassetid://%*"):format(assetId)
            else
                assetId
        local u29 = Content.fromUri(v1)
        local u33 = a1.startTime or 0
        local trimmedLen = a1.trimmedLen
        local u35 = {startTime = u33}
        u35.endTime = if trimmedLen == nil then nil else u33 + trimmedLen
        local v2 = a1.volume or 1
        local AudioPlayer = Instance.new("AudioPlayer")
        AudioPlayer.Name = ("Music_%*"):format(a1.id)
        AudioPlayer.AudioContent = u29
        AudioPlayer.PlaybackSpeed = 0
        AudioPlayer.TimePosition = u33
        AudioPlayer.Parent = parent
        local u58 = false

        return {
            kind = "music",
            usesDecoder = false,
            id = a1.id,
            assets = function() -- Line: 109; upvalues: u29 (val)
                return {u29}
            end,
            download = function() -- Line: 113; upvalues: u58 (ref), a2 (val), u29 (val)
                if u58 then
                    return
                end

                a2.contentProvider:PreloadAsync({u29.Uri})
            end,
            getAudioSource = function() -- Line: 123; upvalues: AudioPlayer (val)
                return AudioPlayer
            end,
            audioStem = {stemId = a1.id, defaultVolume = v2},
            play = function() -- Line: 127; upvalues: u58 (ref), AudioPlayer (val)
                if u58 then
                    return
                end

                AudioPlayer.PlaybackSpeed = 1

                if not AudioPlayer.IsPlaying then
                    AudioPlayer:Play()
                end
            end,
            pause = function() -- Line: 137; upvalues: u58 (ref), AudioPlayer (val)
                if u58 then
                    return
                end

                AudioPlayer.PlaybackSpeed = 0
            end,
            seek = function(a1) -- Line: 146; upvalues: u58 (ref), u33 (val), AudioPlayer (val); types: a1: number
                if u58 then
                    return
                end

                local v1 = u33 + a1
                local TimeLength = AudioPlayer.TimeLength

                if TimeLength > 0 then
                    v1 = math.clamp(v1, 0, TimeLength)
                end

                AudioPlayer.TimePosition = v1
            end,
            realignToRegionStart = function() -- Line: 158; upvalues: u58 (ref), AudioPlayer (val), u33 (val)
                if u58 then
                    return
                end

                AudioPlayer.TimePosition = u33
            end,
            getRegion = function() -- Line: 165; upvalues: u35 (val)
                return u35
            end,
            dispose = function() -- Line: 169; upvalues: u58 (ref), AudioPlayer (val)
                if u58 then
                    return
                end

                u58 = true
                AudioPlayer:Destroy()
            end,
        }
    end,
}