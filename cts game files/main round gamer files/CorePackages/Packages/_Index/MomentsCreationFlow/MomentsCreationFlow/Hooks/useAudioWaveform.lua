-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Hooks.useAudioWaveform
-- Decompile time: 4.56 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local useEffect = React.useEffect
local Constants = require(MomentsCreationFlow.Constants)
local LocalPlayer = Players.LocalPlayer
local SegmentSelectorWidth = Constants.AudioWaveform.SegmentSelectorWidth
local WaveformWidth = Constants.AudioWaveform.WaveformWidth
local WaveformPadding = Constants.AudioWaveform.WaveformPadding

local function assetIdAsContent(a1) -- Line: 18; types: a1: number
    return (("rbxassetid://%*"):format(a1))
end

local function normalizeWaveform(a1) -- Line: 22; types: a1: table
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
    -- Line: 47
    -- upvalues: React (val), SegmentSelectorWidth (val), WaveformWidth (val), WaveformPadding (val), useEffect (val)
    -- upvalues: LocalPlayer (val), normalizeWaveform (val)
    -- types: a1: number, a2: number
    local v1, u6 = React.useState({})
    local u10 = React.useRef(nil)
    local v2 = {a2}
    local u16 = React.useMemo(
        function()
            -- Line: 51
            -- upvalues: SegmentSelectorWidth (upval), WaveformWidth (upval), WaveformPadding (upval), a2 (val)
            return SegmentSelectorWidth / (WaveformWidth + WaveformPadding) / a2
        end,
        v2
    )
    local v3 = {a1}
    local u22 = React.useMemo(
        function() -- Line: 55; upvalues: a1 (val)
            return (("rbxassetid://%*"):format(a1))
        end,
        v3
    )
    local v4 = {a1, a2}

    useEffect(
        function() -- Line: 59; upvalues: u22 (val), u10 (val), LocalPlayer (upval)
            local Folder = Instance.new("Folder")
            Folder.Name = "AudioWaveform"
            local AudioPlayer = Instance.new("AudioPlayer")
            AudioPlayer.Asset = u22
            AudioPlayer.Parent = Folder
            u10.current = AudioPlayer
            Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")

            return function() -- Line: 70; upvalues: Folder (val)
                Folder:Destroy()
            end
        end,
        v4
    )

    local u33 = React.useCallback(
        function() -- Line: 78; upvalues: u10 (val), u16 (val), u6 (val), normalizeWaveform (upval)
            local current = u10.current

            if current and current.IsReady then
                task.spawn(function()
                    -- Line: 82
                    -- upvalues: current (val), u16 (upval), u6 (upval), normalizeWaveform (upval)
                    local WaveformAsync = current:GetWaveformAsync(NumberRange.new(0, current.TimeLength), u16 * current.TimeLength)
                    u6((normalizeWaveform(WaveformAsync)))
                end)
            end
        end,
        {}
    )
    useEffect(
        function() -- Line: 92; upvalues: u10 (val), u33 (val)
            local current = u10.current
            local u2 = {}

            if current then
                table.insert(u2, ((current:GetPropertyChangedSignal("IsReady")):Connect(u33)))
            end

            return function() -- Line: 99; upvalues: u2 (val)
                for i, j in u2 do
                    j:Disconnect()
                end
            end
        end,
        {}
    )

    return v1
end