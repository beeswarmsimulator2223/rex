-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Modules.PartyAudioPlayer
-- Decompile time: 3.64 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local EngineFeature = game:GetEngineFeature("PartyVoiceVolume")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CrossExperience = script:FindFirstAncestor("CrossExperience")

require(CrossExperience.Types)

local u29 = game:DefineFastInt("PartyVoiceAudioFaderVolumePerc", 100)
local EngineFeature_2 = game:GetEngineFeature("AudioPlayerUpdateAssetAPI")
local u35 = {}
u35.__index = u35

function u35.new() -- Line: 17; upvalues: u35 (val)
    local v1 = {isInitialized = false, audioPlayers = {}}
    setmetatable(v1, u35)

    return v1
end

function u35:addSound(a2, a3) -- Line: 28; upvalues: EngineFeature_2 (val); types: self: table, a3: string
    local AudioPlayer = Instance.new("AudioPlayer")
    AudioPlayer.Parent = workspace

    if not EngineFeature_2 then
        AudioPlayer.AssetId = a3
    else
        AudioPlayer.Asset = a3
    end

    local Wire = Instance.new("Wire")
    Wire.Parent = workspace
    Wire.SourceInstance = AudioPlayer
    Wire.TargetInstance = self.sfxAudioFader
    self.audioPlayers[a2] = AudioPlayer
end

function u35:initialize()
    -- Line: 46
    -- upvalues: u29 (val), ReplicatedStorage (val), EngineFeature (val), UserGameSettings (val)
    if u29 ~= 100 then
        local AudioFader = ReplicatedStorage:WaitForChild("AudioFader")
        AudioFader.Volume = u29 / 100
    end

    local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
    AudioDeviceOutput.Parent = workspace
    local AudioFader_2 = Instance.new("AudioFader")
    AudioFader_2.Parent = workspace

    if u29 ~= 100 then
        AudioFader_2.Volume = u29 / 100
    end

    local Wire = Instance.new("Wire")
    Wire.Parent = workspace
    Wire.SourceInstance = AudioFader_2
    Wire.TargetInstance = AudioDeviceOutput
    self.sfxAudioFader = AudioFader_2

    self:addSound("join", "rbxassetid://87296803139875")
    self:addSound("leave", "rbxassetid://108128059974752")

    self.isInitialized = true

    if EngineFeature then
        self.onPartyVoiceVolumeChangedSignal = (UserGameSettings:GetPropertyChangedSignal("PartyVoiceVolume")):Connect(function()
            -- Line: 75
            -- upvalues: self (val)
            self:playSound("join")
        end)
    end
end

function u35:playSound(a2) -- Line: 81
    if not self.isInitialized then
        self:initialize()
    end

    if self.isInitialized and self.audioPlayers[a2] then
        local v1 = self.audioPlayers[a2]
        v1.TimePosition = 0

        self.audioPlayers[a2]:Play()
    end
end

function u35.disconnect(a1) -- Line: 94
    if a1.onPartyVoiceVolumeChangedSignal then
        a1.onPartyVoiceVolumeChangedSignal:Disconnect()
    end
end

u35.default = u35.new()

return u35