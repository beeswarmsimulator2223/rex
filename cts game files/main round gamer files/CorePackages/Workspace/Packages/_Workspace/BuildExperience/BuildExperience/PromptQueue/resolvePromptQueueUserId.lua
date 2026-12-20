-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.PromptQueue.resolvePromptQueueUserId
-- Decompile time: 0.77 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Players = game:GetService("Players")
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore

return function() -- Line: 10; upvalues: LocalUserIdStore (val), Players (val)
    local v1 = tonumber((LocalUserIdStore.getCurrentUserId(false)))

    if v1 ~= nil then
        return v1
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil then
        return LocalPlayer.UserId
    end

    return 0
end