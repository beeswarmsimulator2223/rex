-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagStreamNotificationDropdownFocusedOwner
-- Decompile time: 2.44 ms

local FFlagAppChatRemoveNotifications = require(script.Parent.FFlagAppChatRemoveNotifications)
local FFlagStreamNotificationDropdownSingleOwner = require(script.Parent.FFlagStreamNotificationDropdownSingleOwner)

return game:DefineFastFlag("StreamNotificationDropdownFocusedOwner", false)
    and FFlagAppChatRemoveNotifications and FFlagStreamNotificationDropdownSingleOwner