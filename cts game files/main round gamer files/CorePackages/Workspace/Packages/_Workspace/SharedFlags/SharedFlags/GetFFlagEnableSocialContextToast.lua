-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableSocialContextToast
-- Decompile time: 0.74 ms

game:DefineFastFlag("EnableSocialContextToast", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableSocialContextToast")
end