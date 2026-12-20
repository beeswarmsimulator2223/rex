-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagFlyoutSidePanelUseProfileFrameThumbnail
-- Decompile time: 18.45 ms

local GetFFlagProfileFrameThumbnailEnabled = require(script.Parent.GetFFlagProfileFrameThumbnailEnabled)
return game:DefineFastFlag("FlyoutSidePanelUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()