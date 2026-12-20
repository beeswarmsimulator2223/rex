-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFIntAccountRecoverySecondsBetweenResends
-- Decompile time: 0.93 ms

game:DefineFastInt("AccountRecoverySecondsBetweenResends", 30)
return function() -- Line: 3
    return game:GetFastInt("AccountRecoverySecondsBetweenResends")
end