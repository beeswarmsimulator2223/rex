-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Friends.userPresenceText
-- Decompile time: 0.85 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local PresenceType = require(FriendsLanding.dependencies).RoduxPresence.Enums.PresenceType

return {
    [PresenceType.Offline] = "Common.Presence.Label.Offline",
    [PresenceType.Online] = "Common.Presence.Label.Online",
    [PresenceType.InGame] = "Common.Presence.Label.Online",
    [PresenceType.InStudio] = "Common.Presence.Label.Online",
}