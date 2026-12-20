-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagEnableNewInviteSendEndpoint
-- Decompile time: 0.59 ms

game:GetService("Players")

local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local NewInviteMenuExperimentManager = require(Modules.Settings.Pages.ShareGame.NewInviteMenuExperimentManager)

game:DefineFastFlag("EnableNewInviteSendEndpoint", false)
game:DefineFastFlag("EnableNewInviteSendEndpointIXP", false)

return function() -- Line: 10; upvalues: NewInviteMenuExperimentManager (val)
    return game:GetFastFlag("EnableNewInviteSendEndpoint")
        or game:GetFastFlag("EnableNewInviteSendEndpointIXP")
            and NewInviteMenuExperimentManager.default:getCustomizationEnabled()
end