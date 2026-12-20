-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFIntAccountSwitcherAccountLimit
-- Decompile time: 0.38 ms

game:DefineFastInt("AccountSwitcherAccountLimit", 5)
return function() -- Line: 3
    return game:GetFastInt("AccountSwitcherAccountLimit")
end