-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagCheckUniversePlaceBeforeSuspending
-- Decompile time: 0.32 ms

game:DefineFastFlag("CheckUniversePlaceBeforeSuspending", false)
return function() -- Line: 3
    return game:GetFastFlag("CheckUniversePlaceBeforeSuspending")
end