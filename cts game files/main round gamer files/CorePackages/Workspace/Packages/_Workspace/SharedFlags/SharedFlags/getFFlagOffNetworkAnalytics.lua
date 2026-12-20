-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.getFFlagOffNetworkAnalytics
-- Decompile time: 1.31 ms

game:DefineFastFlag("OffNetworkAnalytics", false)
return function() -- Line: 3
    return game:GetFastFlag("OffNetworkAnalytics")
end