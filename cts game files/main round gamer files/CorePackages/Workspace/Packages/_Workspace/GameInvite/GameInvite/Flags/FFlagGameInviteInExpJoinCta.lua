-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Flags.FFlagGameInviteInExpJoinCta
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagGameInviteInExpUserListRenderer = require(script.Parent.FFlagGameInviteInExpUserListRenderer)

return SharedFlags.FFlagGameInviteInExpJoinCta3
    and FFlagGameInviteInExpUserListRenderer
        and SharedFlags.FFlagUserListCtaIntegrationEnabled
            and SharedFlags.FFlagGameJoinCardOptionalActions