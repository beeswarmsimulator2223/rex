-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.Flags.FFlagNotificationThumbnailUseProfileFrameThumbnail
-- Decompile time: 0.72 ms

local Parent_3 = script.Parent.Parent.Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent_3.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("NotificationThumbnailUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()