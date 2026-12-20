-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ServerSound.SoundDispatcherInstaller
-- Decompile time: 2.39 ms

local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayer = game:GetService("StarterPlayer")
local ServerUtil = require(script.Parent.Parent.ServerUtil)

local function HasOldSoundScripts() -- Line: 11; upvalues: ServerScriptService (val), StarterPlayer (val)
    if ServerScriptService:FindFirstChild("SoundDispatcher") then
        return true
    end

    local StarterCharacterScripts = StarterPlayer:FindFirstChildOfClass("StarterCharacterScripts")

    if StarterCharacterScripts and StarterCharacterScripts:FindFirstChild("Sound") then
        return true
    end

    return false
end

local function LoadScript(a1, a2) -- Line: 24; upvalues: ServerUtil (val)
    local v1 = script.Parent:WaitForChild(a1)
    local Script = Instance.new("Script")
    Script.Name = a1
    Script.Source = ServerUtil.getSourceForServerScript(v1)
    Script.Parent = a2

    return Script
end

return function() -- Line: 33; upvalues: ServerScriptService (val), StarterPlayer (val), ServerUtil (val)
    local v1

    if not ServerScriptService:FindFirstChild("SoundDispatcher") then
        local StarterCharacterScripts = StarterPlayer:FindFirstChildOfClass("StarterCharacterScripts")
        v1 = if not StarterCharacterScripts then
            false
        else
            not not StarterCharacterScripts:FindFirstChild("Sound")
    else
        v1 = true
    end

    if not v1 then
        return
    end

    v1 = true
    local SoundDispatcher = ServerScriptService:FindFirstChild("SoundDispatcher")

    if not SoundDispatcher then
        v1 = false
        local SoundDispatcher_2 = script.Parent:WaitForChild("SoundDispatcher")
        SoundDispatcher = Instance.new("Script")
        SoundDispatcher.Name = "SoundDispatcher"
        SoundDispatcher.Source = ServerUtil.getSourceForServerScript(SoundDispatcher_2)
        SoundDispatcher.Parent = ServerScriptService
    end

    if not ServerScriptService:FindFirstChild("SoundDispatcher") then
        local v2 = SoundDispatcher:Clone()
        v2.Archivable = false
        v2.Parent = ServerScriptService
    end

    SoundDispatcher.Archivable = v1
end