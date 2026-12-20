-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagAuthFlowProviderEnabled
-- Decompile time: 0.47 ms

game:DefineFastFlag("AuthFlowProviderEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("AuthFlowProviderEnabled")
end