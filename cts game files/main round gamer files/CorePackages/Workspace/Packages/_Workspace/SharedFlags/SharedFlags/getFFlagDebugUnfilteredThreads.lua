-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.getFFlagDebugUnfilteredThreads
-- Decompile time: 0.35 ms

game:DefineFastFlag("DebugUnfilteredThreads", false)
return function() -- Line: 3
    return game:GetFastFlag("DebugUnfilteredThreads")
end