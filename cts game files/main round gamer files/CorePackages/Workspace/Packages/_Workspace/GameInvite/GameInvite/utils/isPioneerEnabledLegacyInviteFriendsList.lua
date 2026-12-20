-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.isPioneerEnabledLegacyInviteFriendsList
-- Decompile time: 0.56 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local Parent = GameInvite.Parent
local FFlagPioneerEnabledLegacyInviteFriendsList = require(GameInvite.Flags.FFlagPioneerEnabledLegacyInviteFriendsList)
local isPioneerLaunch = if not FFlagPioneerEnabledLegacyInviteFriendsList then
    nil
else
    require(Parent.PioneerUtils).isPioneerLaunch
local u19 = if not FFlagPioneerEnabledLegacyInviteFriendsList then false else isPioneerLaunch()

return function() -- Line: 14; upvalues: u19 (val)
    return u19
end