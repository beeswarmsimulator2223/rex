-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagProfileFrameThumbnailEnabled
-- Decompile time: 0.80 ms

game:DefineFastFlag("ProfileFrameThumbnailEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("ProfileFrameThumbnailEnabled")
end