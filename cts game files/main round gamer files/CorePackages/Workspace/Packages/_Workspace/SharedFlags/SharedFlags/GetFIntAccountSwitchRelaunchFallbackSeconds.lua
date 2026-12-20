-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFIntAccountSwitchRelaunchFallbackSeconds
-- Decompile time: 0.40 ms

game:DefineFastInt("AccountSwitchRelaunchFallbackSeconds", 3)
return function() -- Line: 3
    return game:GetFastInt("AccountSwitchRelaunchFallbackSeconds")
end