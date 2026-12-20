-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableAccessBlockAtAppContainerLevel
-- Decompile time: 0.69 ms

game:DefineFastFlag("EnableAccessBlockAtAppContainerLevel", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableAccessBlockAtAppContainerLevel")
end