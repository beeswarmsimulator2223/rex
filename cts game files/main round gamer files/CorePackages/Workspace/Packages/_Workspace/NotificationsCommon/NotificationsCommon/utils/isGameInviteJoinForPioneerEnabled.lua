-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.utils.isGameInviteJoinForPioneerEnabled
-- Decompile time: 0.76 ms

local Parent = script:FindFirstAncestor("NotificationsCommon").Parent
local FFlagGameInviteEnableJoinForPioneer = require(Parent.SharedFlags).FFlagGameInviteEnableJoinForPioneer
local isPioneerLaunch = if not FFlagGameInviteEnableJoinForPioneer then
    nil
else
    require(Parent.PioneerUtils).isPioneerLaunch

if FFlagGameInviteEnableJoinForPioneer then
    return (isPioneerLaunch())
end

return false