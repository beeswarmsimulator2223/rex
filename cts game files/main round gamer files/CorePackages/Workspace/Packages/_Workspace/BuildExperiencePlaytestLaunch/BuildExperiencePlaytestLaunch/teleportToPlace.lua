-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.teleportToPlace
-- Decompile time: 1.44 ms

local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local playtestTeleportRemote = require(script.Parent.playtestTeleportRemote)
local u10 = nil

local function getRemote()
    -- Line: 10
    -- upvalues: u10 (ref), RobloxReplicatedStorage (val), playtestTeleportRemote (val)
    if u10 ~= nil then
        return u10
    end

    local v1 = RobloxReplicatedStorage:WaitForChild(playtestTeleportRemote.REMOTE_NAME, (1 / 0))
    u10 = v1

    return v1
end

return function(a1)
    -- Line: 20
    -- upvalues: u10 (ref), RobloxReplicatedStorage (val), playtestTeleportRemote (val)
    -- types: a1: number
    local v1

    if u10 == nil then
        local v2 = RobloxReplicatedStorage:WaitForChild(playtestTeleportRemote.REMOTE_NAME, (1 / 0))
        u10 = v2
        v1 = v2
    else
        v1 = u10
    end

    v1:FireServer(a1)
end