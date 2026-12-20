-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.FFlagAppChatUseProfileFrameThumbnail
-- Decompile time: 1.32 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("AppChatUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()