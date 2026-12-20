-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagFixCyclicFullscreenIndexEvent
-- Decompile time: 0.32 ms

game:DefineFastFlag("FixCyclicFullscreenIndexEvent", false)
return function() -- Line: 3
    return game:GetFastFlag("FixCyclicFullscreenIndexEvent")
end