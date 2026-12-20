-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.initPlaytestMode
-- Decompile time: 1.33 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GetPlaytestModeStore = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon.GetPlaytestModeStore)
local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)

return function() -- Line: 10; upvalues: GetPlaytestModeStore (val), PlayerPermissionsModule (val), Players (val)
    local u2 = GetPlaytestModeStore(false)
    task.spawn(function() -- Line: 13; upvalues: u2 (val), PlayerPermissionsModule (upval), Players (upval)
        u2.setHasEditAccess(PlayerPermissionsModule.CanPlayerManagePlaceAsync(Players.LocalPlayer))
    end)
end