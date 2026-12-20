-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useAudioWaveform
-- Decompile time: 4.58 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local useEffect = React.useEffect
local Constants = require(MomentsCreation.Constants)
local LocalPlayer = Players.LocalPlayer
local SegmentSelectorWidth = Constants.AudioWaveform.SegmentSelectorWidth
local WaveformWidth = Constants.AudioWaveform.WaveformWidth
local WaveformPadding = Constants.AudioWaveform.WaveformPadding

local function assetIdAsContent(a1) -- Line: 28; types: a1: number
    return (("rbxassetid://%*"):format(a1))
end

local function normalizeWaveform(a1) -- Line: 32; types: a1: table
    local v1
    local v2 = 0
    local v3 = {}

    for i, j in a1 do
        v1 = math.max(0, j)
        table.insert(v3, v1)

        v2 = math.max(v2, v1)
    end

    if v2 == 0 then
        return v3
    end

    local v4 = {}

    for k, n in v3 do
        table.insert(v4, n / v2)
    end

    return v4
end

return function(a1, a2)
    -- Line: 55
    -- upvalues: React (val), useEffect (val), SegmentSelectorWidth (val), WaveformWidth (val), WaveformPadding (val)
    -- upvalues: LocalPlayer (val), normalizeWaveform (val)
    -- types: a1: number, a2: number
    local v1, u6 = React.useState({})
    local v2 = {a1, a2}

    useEffect(
        function()
            -- Line: 63
            -- upvalues: u6 (val), a2 (val), SegmentSelectorWidth (upval), WaveformWidth (upval)
            -- upvalues: WaveformPadding (upval), a1 (val), LocalPlayer (upval), normalizeWaveform (upval)
            u6({})

            if a2 <= 0 then
                return nil
            end

            local u12 = SegmentSelectorWidth / (WaveformWidth + WaveformPadding) / a2
            local Folder = Instance.new("Folder")
            Folder.Name = "AudioWaveform"
            local AudioPlayer = Instance.new("AudioPlayer")
            AudioPlayer.Asset = ("rbxassetid://%*"):format(a1)
            AudioPlayer.Parent = Folder
            Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
            local u32 = false
            local u41 = (AudioPlayer:GetPropertyChangedSignal("IsReady")):Connect(function()
                -- Line: 83
                -- upvalues: u32 (ref), AudioPlayer (val), u12 (val), u6 (upval), normalizeWaveform (upval)
                if not u32 and AudioPlayer.IsReady then
                    task.spawn(function()
                        -- Line: 87
                        -- upvalues: AudioPlayer (upval), u12 (upval), u32 (upval), u6 (upval)
                        -- upvalues: normalizeWaveform (upval)
                        local success, err = pcall(function() -- Line: 88; upvalues: AudioPlayer (upval), u12 (upval)
                            return AudioPlayer:GetWaveformAsync(NumberRange.new(0, AudioPlayer.TimeLength), u12 * AudioPlayer.TimeLength)
                        end)

                        if not u32 and success then
                            u6((normalizeWaveform(err)))
                        end
                    end)
                end
            end)

            if AudioPlayer.IsReady and not u32 and AudioPlayer.IsReady then
                task.spawn(function()
                    -- Line: 87
                    -- upvalues: AudioPlayer (val), u12 (val), u32 (ref), u6 (upval), normalizeWaveform (upval)
                    local success, err = pcall(function() -- Line: 88; upvalues: AudioPlayer (upval), u12 (upval)
                        return AudioPlayer:GetWaveformAsync(NumberRange.new(0, AudioPlayer.TimeLength), u12 * AudioPlayer.TimeLength)
                    end)

                    if not u32 and success then
                        u6((normalizeWaveform(err)))
                    end
                end)
            end

            return function() -- Line: 106; upvalues: u32 (ref), u41 (val), Folder (val)
                u32 = true
                u41:Disconnect()
                Folder:Destroy()
            end
        end,
        v2
    )

    return v1
end