-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Flags.GetFFlagEnableSeamlessVoiceDataConsentToast
-- Decompile time: 0.39 ms

game:DefineFastFlag("EnableSeamlessVoiceDataConsentToast", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableSeamlessVoiceDataConsentToast")
end