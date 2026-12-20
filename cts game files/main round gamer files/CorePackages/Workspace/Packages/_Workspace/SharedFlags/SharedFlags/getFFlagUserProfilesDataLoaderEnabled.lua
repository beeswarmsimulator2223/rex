-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.getFFlagUserProfilesDataLoaderEnabled
-- Decompile time: 0.37 ms

game:DefineFastFlag("UserProfilesDataLoaderEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("UserProfilesDataLoaderEnabled")
end