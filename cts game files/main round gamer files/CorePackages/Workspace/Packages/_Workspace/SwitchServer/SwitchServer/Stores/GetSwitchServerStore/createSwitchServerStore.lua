-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SwitchServer.SwitchServer.Stores.GetSwitchServerStore.createSwitchServerStore
-- Decompile time: 6.09 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local SwitchServer = script:FindFirstAncestor("SwitchServer")
local Parent = SwitchServer.Parent
local CoreScriptsCommon = require(Parent.CoreScriptsCommon)
local Signals = require(Parent.Signals)
local SwitchServerTelemetry = require(SwitchServer.Telemetry.SwitchServerTelemetry)
local STANDARD_SERVER = CoreScriptsCommon.Constants.STANDARD_SERVER

local function fetchAndUpdateShouldSwitchServer(a1)
    -- Line: 21
    -- upvalues: RunService (val), Players (val), RobloxReplicatedStorage (val), STANDARD_SERVER (val)
    -- types: a1: function
    task.spawn(function()
        -- Line: 22
        -- upvalues: RunService (upval), Players (upval), RobloxReplicatedStorage (upval), STANDARD_SERVER (upval)
        -- upvalues: a1 (val)
        if not RunService:IsStudio()
            and game:GetEngineFeature("GameIdToExcludeAvailable")
            and Players.MaxPlayers ~= 1 then
            local GetServerType = RobloxReplicatedStorage:WaitForChild("GetServerType", 2)

            if not GetServerType then
                return
            end

            local success, err = pcall(function() -- Line: 36; upvalues: GetServerType (val)
                return GetServerType:InvokeServer()
            end)

            if success then
                a1(err == STANDARD_SERVER)
            end
        end
    end)
end

return function()
    -- Line: 46
    -- upvalues: Signals (val), RunService (val), Players (val), RobloxReplicatedStorage (val), STANDARD_SERVER (val)
    -- upvalues: SwitchServerTelemetry (val)
    local v1, u4 = Signals.createSignal(false)
    task.spawn(function()
        -- Line: 22
        -- upvalues: RunService (upval), Players (upval), RobloxReplicatedStorage (upval), STANDARD_SERVER (upval)
        -- upvalues: u4 (val)
        if not RunService:IsStudio()
            and game:GetEngineFeature("GameIdToExcludeAvailable")
            and Players.MaxPlayers ~= 1 then
            local GetServerType = RobloxReplicatedStorage:WaitForChild("GetServerType", 2)

            if not GetServerType then
                return
            end

            local success, err = pcall(function() -- Line: 36; upvalues: GetServerType (val)
                return GetServerType:InvokeServer()
            end)

            if success then
                u4(err == STANDARD_SERVER)
            end
        end
    end)

    local v2, u12 = Signals.createSignal(false)

    return {
        shouldEnableSwitchServer = v1,
        isConfirmationOpen = v2,
        setConfirmationOpen = function(a1) -- Line: 50; upvalues: SwitchServerTelemetry (upval), u12 (val); types: a1: boolean
            if a1 then
                SwitchServerTelemetry.sendSwitchServerButtonActions({event_type = "click"})
            end

            u12(a1)
        end,
    }
end