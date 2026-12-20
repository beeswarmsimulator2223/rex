-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Flags.FFlagFlyoutAlternateEntryPointUseProfileFrameThumbnail
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("FlyoutSidePanel")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("FlyoutAlternateEntryPointUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()