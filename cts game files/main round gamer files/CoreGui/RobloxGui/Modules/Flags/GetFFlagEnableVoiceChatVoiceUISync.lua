-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagEnableVoiceChatVoiceUISync
-- Decompile time: 0.64 ms

game:DefineFastFlag("EnableVoiceChatVoiceUISync", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableVoiceChatVoiceUISync")
end