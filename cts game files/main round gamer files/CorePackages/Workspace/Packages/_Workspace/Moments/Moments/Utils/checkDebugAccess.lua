-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Utils.checkDebugAccess
-- Decompile time: 0.90 ms

local Players = game:GetService("Players")
local Moments = script:FindFirstAncestor("Moments")
local GetFStringMomentsDebugModeAllowList = require(Moments.Flags.GetFStringMomentsDebugModeAllowList)
local parseUserAllowList = require(Moments.Utils.parseUserAllowList)

return function()
    -- Line: 15
    -- upvalues: Players (val), parseUserAllowList (val), GetFStringMomentsDebugModeAllowList (val)
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return false
    end

    return parseUserAllowList(GetFStringMomentsDebugModeAllowList(), LocalPlayer.UserId)
end