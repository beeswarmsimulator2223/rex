-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagPauseMuteFix
-- Decompile time: 0.67 ms

game:DefineFastFlag("PauseMuteFixV2", false)
return function() -- Line: 3
    return game:GetFastFlag("PauseMuteFixV2")
end