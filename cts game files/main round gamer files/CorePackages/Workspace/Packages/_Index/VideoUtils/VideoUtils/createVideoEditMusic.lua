-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.createVideoEditMusic
-- Decompile time: 4.07 ms

return function(a1, a2) -- Line: 8; types: a1: string, a2: function
    local Folder = Instance.new("Folder")
    Folder.Name = "VideoEditMusic"
    Folder.Parent = game:GetService("CoreGui")
    local AudioPlayer = Instance.new("AudioPlayer")
    AudioPlayer.Asset = ("rbxassetid://%*"):format(a1)
    AudioPlayer.PlaybackSpeed = 0
    AudioPlayer.Parent = Folder
    local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
    AudioDeviceOutput.Parent = Folder
    local Wire = Instance.new("Wire")
    Wire.SourceInstance = AudioPlayer
    Wire.TargetInstance = AudioDeviceOutput
    Wire.Parent = Folder
    local u26 = false
    local u34 = (AudioPlayer:GetPropertyChangedSignal("IsReady")):Connect(function()
        -- Line: 23
        -- upvalues: AudioPlayer (val), u26 (ref), a2 (val)
        if AudioPlayer.IsReady then
            if u26 and not AudioPlayer.IsPlaying then
                AudioPlayer:Play()
            end

            AudioPlayer.TimePosition = a2()
        end
    end)

    AudioPlayer:Play()

    return {
        setPosition = function(a1) -- Line: 34; upvalues: AudioPlayer (val); types: a1: number
            AudioPlayer.TimePosition = a1
        end,
        setPlaying = function(a1) -- Line: 37; upvalues: u26 (ref), AudioPlayer (val), a2 (val); types: a1: boolean
            u26 = a1

            if a1 and AudioPlayer.IsReady and not AudioPlayer.IsPlaying then
                AudioPlayer:Play()

                AudioPlayer.TimePosition = a2()
            end

            AudioPlayer.PlaybackSpeed = if not a1 then 0 else 1
        end,
        destroy = function() -- Line: 46; upvalues: u34 (val), Folder (val)
            u34:Disconnect()
            Folder:Destroy()
        end,
    }
end