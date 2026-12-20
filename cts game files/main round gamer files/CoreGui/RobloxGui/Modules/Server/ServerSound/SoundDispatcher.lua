-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerSound.SoundDispatcher
-- Decompile time: 2.85 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local u10 = {}
local DefaultSoundEvents = ReplicatedStorage:FindFirstChild("DefaultSoundEvents")

if not DefaultSoundEvents then
    DefaultSoundEvents = Instance.new("Folder")
    DefaultSoundEvents.Name = "DefaultSoundEvents"
    DefaultSoundEvents.Archivable = false
    DefaultSoundEvents.Parent = ReplicatedStorage
end

local function createEvent(a1, a2) -- Line: 27; upvalues: DefaultSoundEvents (ref)
    local v1 = DefaultSoundEvents:FindFirstChild(a1)

    if not v1 then
        v1 = Instance.new(a2)
        v1.Name = a1
        v1.Parent = DefaultSoundEvents
    end

    return v1
end

local DefaultServerSoundEvent = DefaultSoundEvents:FindFirstChild("DefaultServerSoundEvent")

if not DefaultServerSoundEvent then
    DefaultServerSoundEvent = Instance.new("RemoteEvent")
    DefaultServerSoundEvent.Name = "DefaultServerSoundEvent"
    DefaultServerSoundEvent.Parent = DefaultSoundEvents
end

local AddCharacterLoadedEvent = DefaultSoundEvents:FindFirstChild("AddCharacterLoadedEvent")

if not AddCharacterLoadedEvent then
    AddCharacterLoadedEvent = Instance.new("RemoteEvent")
    AddCharacterLoadedEvent.Name = "AddCharacterLoadedEvent"
    AddCharacterLoadedEvent.Parent = DefaultSoundEvents
end

local RemoveCharacterEvent = DefaultSoundEvents:FindFirstChild("RemoveCharacterEvent")

if not RemoveCharacterEvent then
    RemoveCharacterEvent = Instance.new("RemoteEvent")
    RemoveCharacterEvent.Name = "RemoveCharacterEvent"
    RemoveCharacterEvent.Parent = DefaultSoundEvents
end

local function removeCharacter(a1) -- Line: 55; upvalues: u10 (val)
    u10[a1] = nil
end

local SoundDispatcher = DefaultSoundEvents:FindFirstChild("SoundDispatcher")

if not SoundDispatcher then
    SoundDispatcher = Instance.new("BindableEvent")
    SoundDispatcher.Name = "SoundDispatcher"
    SoundDispatcher.Parent = DefaultSoundEvents
end

SoundDispatcher.Event:Connect(function(a1, a2, a3, a4) -- Line: 43; upvalues: u10 (val), DefaultServerSoundEvent (val)
    if u10[a1] then
        DefaultServerSoundEvent:FireClient(a1, a2, a3, a4)
    end
end)

DefaultServerSoundEvent.OnServerEvent:Connect(function() -- Line: 63
end)

AddCharacterLoadedEvent.OnServerEvent:Connect(function(a1) -- Line: 50; upvalues: u10 (val)
    u10[a1] = true
end)

RemoveCharacterEvent.OnServerEvent:Connect(removeCharacter)
Players.PlayerRemoving:Connect(removeCharacter)