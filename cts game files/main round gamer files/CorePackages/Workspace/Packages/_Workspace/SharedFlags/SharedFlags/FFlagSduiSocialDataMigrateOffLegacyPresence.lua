-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagSduiSocialDataMigrateOffLegacyPresence
-- Decompile time: 0.72 ms

local FFlagFriendsStoreSortOnlineFriendsByRank = require(script.Parent.FFlagFriendsStoreSortOnlineFriendsByRank)
local FFlagDataHydrationAccountReset = require(script.Parent.FFlagDataHydrationAccountReset)

return game:DefineFastFlag("SduiSocialDataMigrateOffLegacyPresence2", false)
    and FFlagFriendsStoreSortOnlineFriendsByRank and FFlagDataHydrationAccountReset