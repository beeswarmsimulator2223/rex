-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagEnableNewInviteMenu
-- Decompile time: 0.85 ms

local Players = game:GetService("Players")
local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local NewInviteMenuExperimentManager = require(Modules.Settings.Pages.ShareGame.NewInviteMenuExperimentManager)

game:DefineFastInt("EnableNewInviteMenuStyleRollout", 0)
game:DefineFastFlag("EnableNewInviteMenuStyle", false)

return function() -- Line: 10; upvalues: Players (val), NewInviteMenuExperimentManager (val)
    if not Players.LocalPlayer then
        return false
    end

    if game:GetFastFlag("EnableNewInviteMenuStyle") then
        return true
    end

    local LocalPlayer = Players.LocalPlayer
    local FastInt = game:GetFastInt("EnableNewInviteMenuStyleRollout")

    if LocalPlayer.UserId % 100 < FastInt then
        return true
    end

    return NewInviteMenuExperimentManager.default:getStyleEnabled()
end