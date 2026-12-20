-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagVoiceChatUILogging
-- Decompile time: 0.43 ms

game:DefineFastFlag("VoiceChatUILogging", false)
return function() -- Line: 3
    return game:GetFastFlag("VoiceChatUILogging")
end