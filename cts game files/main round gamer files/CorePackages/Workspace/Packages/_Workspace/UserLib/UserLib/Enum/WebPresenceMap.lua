-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Enum.WebPresenceMap
-- Decompile time: 1.24 ms

local UserLib = script:FindFirstAncestor("UserLib")
local User = require(UserLib.Models.User)

return {
    [0] = User.PresenceType.OFFLINE,
    User.PresenceType.ONLINE,
    User.PresenceType.IN_GAME,
    User.PresenceType.IN_STUDIO,
}