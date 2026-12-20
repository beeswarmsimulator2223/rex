-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableToastIconSupport
-- Decompile time: 0.41 ms

game:DefineFastFlag("EnableToastIconSupport", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableToastIconSupport")
end