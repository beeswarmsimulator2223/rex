-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFIntIconSelectionTimeout
-- Decompile time: 0.62 ms

game:DefineFastInt("IconSelectionTimeout", 10)
return function() -- Line: 3
    return game:GetFastInt("IconSelectionTimeout")
end