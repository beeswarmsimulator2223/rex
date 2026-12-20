-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.getFFlagRemoveVirtualEventsExperiment
-- Decompile time: 0.42 ms

game:DefineFastFlag("RemoveVirtualEventsExperiment", false)
return function() -- Line: 3
    return game:GetFastFlag("RemoveVirtualEventsExperiment")
end