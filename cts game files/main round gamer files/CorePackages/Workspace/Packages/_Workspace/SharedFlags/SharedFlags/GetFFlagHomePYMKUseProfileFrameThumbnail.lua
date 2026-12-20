-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagHomePYMKUseProfileFrameThumbnail
-- Decompile time: 0.94 ms

local GetFFlagProfileFrameThumbnailEnabled = require(script.Parent.GetFFlagProfileFrameThumbnailEnabled)
game:DefineFastFlag("HomePYMKUseProfileFrameThumbnail", false)

return function() -- Line: 5; upvalues: GetFFlagProfileFrameThumbnailEnabled (val)
    return game:GetFastFlag("HomePYMKUseProfileFrameThumbnail") and GetFFlagProfileFrameThumbnailEnabled()
end