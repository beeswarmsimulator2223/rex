-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Flags.FFlagFriendsPageUserListCtaEnabled
-- Decompile time: 0.47 ms

local Parent = (script:FindFirstAncestor("FriendsLanding")).Parent
local SharedFlags = require(Parent.SharedFlags)

return game:DefineFastFlag("FriendsPageUserListCtaEnabled", false)
    and SharedFlags.FFlagFriendsPageUserListEnabled
        and SharedFlags.FFlagUserListCtaIntegrationEnabled
            and SharedFlags.FFlagUserListSurfacePresenceWins
                and SharedFlags.FFlagUserListDefaultCtaWidths