-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagSeamlessVoiceConsentToastPolicy
-- Decompile time: 0.35 ms

game:DefineFastFlag("SeamlessVoiceConsentToastPolicy", false)
return function() -- Line: 3
    return game:GetFastFlag("SeamlessVoiceConsentToastPolicy")
end