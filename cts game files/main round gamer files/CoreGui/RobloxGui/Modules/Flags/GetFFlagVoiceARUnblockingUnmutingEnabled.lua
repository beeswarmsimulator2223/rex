-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagVoiceARUnblockingUnmutingEnabled
-- Decompile time: 0.27 ms

game:DefineFastFlag("VoiceARUnblockingUnmutingEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("VoiceARUnblockingUnmutingEnabled")
end