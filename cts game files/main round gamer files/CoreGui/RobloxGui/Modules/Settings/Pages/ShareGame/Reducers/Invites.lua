-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Reducers.Invites
-- Decompile time: 1.34 ms

local CorePackages = game:GetService("CorePackages")
local ShareGame = (game:GetService("CoreGui")).RobloxGui.Modules.Settings.Pages.ShareGame
local Immutable = require(CorePackages.Workspace.Packages.AppCommonLib).Immutable
local ReceivedUserInviteStatus = require(ShareGame.Actions.ReceivedUserInviteStatus)

return function(a1, a2) -- Line: 9; upvalues: ReceivedUserInviteStatus (val), Immutable (val)
    local v1 = a1 or {}

    if a2.type == ReceivedUserInviteStatus.name then
        v1 = Immutable.Set(v1, a2.userId, a2.inviteStatus)
    end

    return v1
end