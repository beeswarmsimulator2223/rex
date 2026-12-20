-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.shouldShowJoinCta
-- Decompile time: 0.81 ms

local GameInvite = script:FindFirstAncestor("GameInvite")
local GameInviteConstants = require(GameInvite.GameInviteConstants)

require(GameInvite.gameInviteModalType)

local u11 = {[GameInviteConstants.Triggers.GameMenu] = true}

return function(a1) -- Line: 10; upvalues: u11 (val)
    return u11[a1.trigger] == true
end