-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SoundManager.SoundManager.SoundManager
-- Decompile time: 17.84 ms

local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local RobloxGui = CoreGui.RobloxGui
local Parent = script.Parent.Parent
local Cryo = require(Parent.Cryo)
local u24 = require(Parent.Lumberyak).Logger.new(nil, "SoundManager")
local Sounds = require(script.Parent.Sounds)
local SoundEffects = require(script.Parent.SoundEffects)
local SoundGroups = require(script.Parent.SoundGroups)
local u40 = {}
u40.__index = u40
local u41 = {Looped = false, PlaybackSpeed = 1, Volume = 1}
local u42 = {}

local function fadeVolume(a1, a2, a3, a4)
    -- Line: 36
    -- upvalues: u42 (val), RunService (val)
    -- types: a2: number, a3: number, a4: string
    if a2 < 0 then
        error(a4 .. " cannot have a negative fadeIn/fadeOut time.")
    end

    local u15 = (a3 - a1.Volume) / a2

    if u42[a1.SoundId] and u42[a1.SoundId].Connected then
        u42[a1.SoundId]:Disconnect()
    end

    u42[a1.SoundId] = (RunService.Heartbeat:Connect(function(a1_2)
        -- Line: 45
        -- upvalues: u15 (val), a1 (val), u42 (upval), a3 (val)
        local v1 = a1.Volume + u15 * a1_2

        if v1 <= 0 then
            a1.Volume = 0
            a1:Stop()
            u42[a1.SoundId]:Disconnect()

            return
        end

        if not (a3 <= v1) then
            a1.Volume = v1
            return
        end

        a1.Volume = a3
        u42[a1.SoundId]:Disconnect()
    end))
end

function u40._createSoundEffect(a1, a2, a3, a4, a5)
    -- Line: 76
    -- upvalues: SoundEffects (val)
    -- types: a1: table, a2: string, a3: string, a4: table
    if not SoundEffects[a2] then
        error(a2 .. " does not exist in list of SoundEffects")
    end

    local v1 = Instance.new(a2)

    for k, v in pairs(a4) do
        v1[k] = v
    end

    v1.Parent = a5
    v1.Name = a3
end

function u40.PlaySound(a1, a2, a3, a4)
    -- Line: 107
    -- upvalues: RobloxGui (val), Sounds (val), Cryo (val), u41 (val), fadeVolume (val)
    -- types: a2: string
    local SoundManager_Sounds = RobloxGui:FindFirstChild("SoundManager_Sounds")

    if not SoundManager_Sounds then
        error("SoundManager's Sounds folder is missing. SoundManager has not been initialized.")
    end

    local v1 = Sounds[a2]

    if not v1 then
        error(a2 .. " does not exist in library of Sounds")
        return
    end

    local v2 = a3 or {}
    local v3 = Cryo.Dictionary.join(
        u41,
        v1.DefaultPlaybackProperties or {},
        v2
    )
    local v4 = SoundManager_Sounds:FindFirstChild(v1.Name)

    if not v4 then
        v4 = Instance.new("Sound")
        v4.Parent = SoundManager_Sounds
        v4.SoundId = v1.SoundId
        v4.Name = v1.Name
    end

    for k, v in pairs(v4:GetChildren()) do
        v:Destroy()
    end

    if a4 then
        v4.SoundGroup = (RobloxGui:FindFirstChild("SoundManager_SoundGroups")):FindFirstChild(a4.Name)
    end

    for k2, i in pairs(v3) do
        if k2 ~= "FadeInTime" and k2 ~= "FadeOutTime" and k2 ~= "Effects" then
            v4[k2] = i
        end
    end

    local _ipairs = ipairs
    local SoundEffects = v3.SoundEffects or {}

    for i2, j in _ipairs(SoundEffects) do
        a1:_createSoundEffect(j.Type, j.Name, j.Properties, v4)
    end

    if v3.FadeInTime then
        v4.Volume = 0
        fadeVolume(v4, v3.FadeInTime, v3.Volume, a2)
    end

    v4:Play()
end

function u40.StopSound(a1, a2)
    -- Line: 168
    -- upvalues: RobloxGui (val), Sounds (val), fadeVolume (val)
    -- types: a1: table, a2: string
    local SoundManager_Sounds = RobloxGui:FindFirstChild("SoundManager_Sounds")

    if not SoundManager_Sounds then
        error("SoundManager's Sounds folder is missing. SoundManager has not been initialized.")
    end

    local v1 = Sounds[a2]

    if not v1 then
        error(a2 .. " does not exist in list of Sounds")
        return
    end

    local v2 = SoundManager_Sounds:FindFirstChild(v1.Name)

    if not v2 then
        error(a2 .. " does not exist")
        return
    end

    local DefaultPlaybackProperties = v1.DefaultPlaybackProperties
    local FadeOutTime = if not DefaultPlaybackProperties then nil else DefaultPlaybackProperties.FadeOutTime

    if FadeOutTime then
        fadeVolume(v2, FadeOutTime, 0, a2)
        return
    end

    v2:Stop()
end

function u40.CreateSoundGroup(a1, a2)
    -- Line: 202
    -- upvalues: SoundGroups (val), RobloxGui (val)
    -- types: a1: table, a2: string
    local v1 = SoundGroups[a2]

    if not v1 then
        error("SoundGroup does not exist in list of SoundGroups")
        return
    end

    local SoundManager_SoundGroups = RobloxGui:FindFirstChild("SoundManager_SoundGroups")

    if not SoundManager_SoundGroups then
        error("SoundManager's SoundGroups folder is missing. SoundManager has not been initialized.")
        return
    end

    if SoundManager_SoundGroups:FindFirstChild(a2) then
        warn("SoundGroup already exists")
        return
    end

    local SoundGroup = Instance.new("SoundGroup")
    SoundGroup.Name = v1.Name
    SoundGroup.Parent = SoundManager_SoundGroups
    SoundGroup.Volume = v1.Volume

    for i, v in ipairs(v1.SoundEffects) do
        a1:_createSoundEffect(v.Type, v.Name, v.Properties, SoundGroup)
    end
end

function u40.SoundGroupAddSoundEffect(a1, a2, a3)
    -- Line: 236
    -- upvalues: SoundGroups (val), RobloxGui (val)
    -- types: a1: table, a2: string
    if not SoundGroups[a2] then
        error("SoundGroup does not exist in list of SoundGroups")
        return
    end

    local SoundManager_SoundGroups = RobloxGui:FindFirstChild("SoundManager_SoundGroups")

    if not SoundManager_SoundGroups then
        error("SoundManager's SoundGroups folder is missing. SoundManager has not been initialized.")
        return
    end

    local v1 = SoundManager_SoundGroups:FindFirstChild(a2)

    if not v1 then
        error("SoundGroup Instance not created")
        return
    end

    if v1:FindFirstChild(a3.Name) then
        error("SoundEffect with name " .. a3.Name .. " already exists for sound group " .. a2)
        return
    end

    a1:_createSoundEffect(a3.Type, a3.Name, a3.Properties, v1)
end

function u40.SoundGroupRemoveSoundEffect(a1, a2, a3)
    -- Line: 269
    -- upvalues: SoundGroups (val), RobloxGui (val)
    -- types: a1: table, a2: string, a3: string
    local v1 = SoundGroups[a2]

    if not v1 then
        error("SoundGroup does not exist in list of SoundGroups")
        return
    end

    local SoundManager_SoundGroups = RobloxGui:FindFirstChild("SoundManager_SoundGroups")

    if not SoundManager_SoundGroups then
        error("SoundManager's SoundGroups folder is missing. SoundManager has not been initialized.")
        return
    end

    local v2 = SoundManager_SoundGroups:FindFirstChild(a2)

    if not v2 then
        error("SoundGroup Instance not created")
        return
    end

    local v3 = v2:FindFirstChild(a3)

    if not v3 then
        error(a3 .. " not found in " .. v1.Name)
    end

    v3:Destroy()
end

function u40.init() -- Line: 300; upvalues: u40 (val), RobloxGui (val), u24 (val)
    local v1 = setmetatable(
        {},
        u40
    )

    if RobloxGui:FindFirstChild("SoundManager_Sounds") then
        u24:warning("SoundManager already initialized")
        return v1
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "SoundManager_Sounds"
    Folder.Parent = RobloxGui
    local Folder_2 = Instance.new("Folder")
    Folder_2.Name = "SoundManager_SoundGroups"
    Folder_2.Parent = RobloxGui

    return v1
end

return u40