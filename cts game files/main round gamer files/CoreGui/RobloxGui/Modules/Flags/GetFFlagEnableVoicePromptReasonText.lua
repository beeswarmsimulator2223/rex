-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagEnableVoicePromptReasonText
-- Decompile time: 0.25 ms

game:DefineFastFlag("EnableVoicePromptReasonText", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableVoicePromptReasonText")
end