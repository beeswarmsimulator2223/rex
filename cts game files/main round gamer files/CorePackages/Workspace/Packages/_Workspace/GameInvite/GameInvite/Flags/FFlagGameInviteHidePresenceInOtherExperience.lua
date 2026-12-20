-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Flags.FFlagGameInviteHidePresenceInOtherExperience
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local SharedFlags = require(Parent.SharedFlags)

return game:DefineFastFlag("GameInviteHidePresenceInOtherExperience", false)
    and SharedFlags.FFlagGameInviteEnableJoinForPioneer