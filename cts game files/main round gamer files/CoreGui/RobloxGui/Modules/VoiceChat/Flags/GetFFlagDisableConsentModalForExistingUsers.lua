-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Flags.GetFFlagDisableConsentModalForExistingUsers
-- Decompile time: 0.68 ms

game:DefineFastFlag("DisableConsentModalForExistingUsers", false)
return function() -- Line: 3
    return game:GetFastFlag("DisableConsentModalForExistingUsers")
end