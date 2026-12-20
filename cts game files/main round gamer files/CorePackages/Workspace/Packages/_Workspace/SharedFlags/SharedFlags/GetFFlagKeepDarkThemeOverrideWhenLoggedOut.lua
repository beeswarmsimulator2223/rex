-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagKeepDarkThemeOverrideWhenLoggedOut
-- Decompile time: 0.59 ms

game:DefineFastFlag("KeepDarkThemeOverrideWhenLoggedOut", false)
return function() -- Line: 6
    return game:GetFastFlag("KeepDarkThemeOverrideWhenLoggedOut")
end