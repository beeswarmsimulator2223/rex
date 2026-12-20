-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagLazyPerfStatsInit
-- Decompile time: 0.22 ms

game:DefineFastFlag("LazyPerfStatsInit", false)
return function() -- Line: 3
    return game:GetFastFlag("LazyPerfStatsInit")
end