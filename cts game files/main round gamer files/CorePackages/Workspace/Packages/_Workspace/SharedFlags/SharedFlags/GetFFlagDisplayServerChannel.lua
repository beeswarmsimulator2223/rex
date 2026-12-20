-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagDisplayServerChannel
-- Decompile time: 0.45 ms

game:DefineFastFlag("DisplayServerChannel", false)
return function() -- Line: 3
    return game:GetFastFlag("DisplayServerChannel")
end