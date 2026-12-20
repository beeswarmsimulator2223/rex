-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.DebugAudioEmitters
-- Decompile time: 6.76 ms

local Songbird = script:FindFirstAncestor("Songbird")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local React = require(Songbird.Parent.React)
local getFFlagDebugMusicSampleSounds = require(Songbird.Flags.getFFlagDebugMusicSampleSounds)
local useEffect = React.useEffect
local u19 = {}
local v1 = {
    className = "Sound",
    title = "Beach Morning LoFi",
    assetId = "rbxassetid://83784623771159",
    position = Vector3.new(50, 0, 0),
}
local v2 = {
    className = "AudioPlayer",
    title = "Mirage Portal",
    assetId = "rbxassetid://75793628822368",
    position = Vector3.new(-50, 0, 0),
}
local v3 = {
    className = "Sound",
    title = "Altogether Elsewhere",
    assetId = "rbxassetid://73856926671353",
    position = Vector3.new(0, 0, 50),
}
local v4 = {
    className = "Sound",
    title = "Shiawase",
    assetId = "rbxassetid://5409360995",
    position = Vector3.new(0, 0, -50),
}
local v5 = {
    className = "Sound",
    title = "Life in an Elevator",
    assetId = "rbxassetid://1841647093",
    position = Vector3.new(100, 0, 0),
    shouldSurfaceToUser = false,
}
local v6 = {
    className = "Sound",
    title = "Explosion",
    assetId = "rbxassetid://157878578",
    position = Vector3.new(0, 0, 100),
    shouldSurfaceToUser = false,
}
u19[1] = v1
u19[2] = v2
u19[3] = v3
u19[4] = v4
u19[5] = v5
u19[6] = v6

local function spawnAudioEmitter(a1) -- Line: 68; types: a1: table
    local Part = Instance.new("Part")
    Part.Position = a1.position
    Part.Anchored = true
    Part.Name = a1.title

    if a1.className ~= "Sound" then
        local AudioPlayer = Instance.new("AudioPlayer")
        AudioPlayer.Asset = a1.assetId
        AudioPlayer.Looping = true
        AudioPlayer.Parent = Part
        local AudioEmitter = Instance.new("AudioEmitter")
        AudioEmitter.Parent = Part
        local Wire = Instance.new("Wire")
        Wire.SourceInstance = AudioPlayer
        Wire.TargetInstance = AudioEmitter
        Wire.Parent = AudioPlayer

        AudioPlayer:Play()
    else
        local Sound = Instance.new("Sound")
        Sound.SoundId = a1.assetId
        Sound.Looped = true
        Sound.RollOffMinDistance = 10
        Sound.RollOffMaxDistance = 40
        Sound.Parent = Part

        Sound:Play()
    end

    Part.Parent = workspace

    return Part
end

return function()
    -- Line: 106
    -- upvalues: getFFlagDebugMusicSampleSounds (val), useEffect (val), u19 (val), spawnAudioEmitter (val)
    -- upvalues: ReplicatedStorage (val)
    if getFFlagDebugMusicSampleSounds() then
        useEffect(
            function() -- Line: 108
                local AudioListener = Instance.new("AudioListener")
                local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
                AudioDeviceOutput.Parent = AudioListener
                local Wire = Instance.new("Wire")
                Wire.SourceInstance = AudioListener
                Wire.TargetInstance = AudioDeviceOutput
                Wire.Parent = AudioListener
                AudioListener.Parent = workspace.CurrentCamera
            end,
            {}
        )

        useEffect(
            function() -- Line: 122; upvalues: u19 (upval), spawnAudioEmitter (upval), ReplicatedStorage (upval)
                local BillboardGui, TextLabel, UIStroke, v1, v2
                local u63 = {}
                local v3 = nil
                local v4 = nil

                for i, j in u19, v3, v4 do
                    v1 = spawnAudioEmitter(j)
                    BillboardGui = Instance.new("BillboardGui")
                    BillboardGui.ExtentsOffsetWorldSpace = Vector3.new(0, 10, 0)
                    BillboardGui.Size = UDim2.fromScale(10, 2)
                    BillboardGui.Adornee = v1
                    TextLabel = Instance.new("TextLabel")
                    TextLabel.Text = j.title
                    TextLabel.Size = UDim2.fromScale(1, 1)
                    TextLabel.Font = Enum.Font.BuilderSansBold
                    TextLabel.TextScaled = true
                    v2 = if j.shouldSurfaceToUser ~= false then
                        Color3.fromHex("#fff")
                    else
                        Color3.fromHex("#c4474f")
                    TextLabel.TextColor3 = v2
                    TextLabel.BackgroundTransparency = 1
                    TextLabel.Parent = BillboardGui
                    UIStroke = Instance.new("UIStroke")
                    UIStroke.Color = Color3.fromHex("#202020")
                    UIStroke.Thickness = 2
                    UIStroke.Parent = TextLabel
                    BillboardGui.Parent = v1

                    table.insert(u63, v1)
                end

                local Sound = Instance.new("Sound")
                Sound.SoundId = "rbxassetid://9048375035"
                Sound.Volume = 0.05
                Sound.Looped = true
                Sound.Parent = ReplicatedStorage

                Sound:Play()

                return function() -- Line: 161; upvalues: Sound (val), u63 (val)
                    Sound:Destroy()

                    for i, j in u63 do
                        j:Destroy()
                    end
                end
            end,
            {}
        )
    end

    return nil
end