-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFIntVoiceToxicityToastDurationSeconds
-- Decompile time: 0.69 ms

game:DefineFastInt("VoiceToxicityToastDurationSeconds", 5)
return function() -- Line: 2
    return game:GetFastInt("VoiceToxicityToastDurationSeconds")
end