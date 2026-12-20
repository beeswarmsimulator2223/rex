-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableCrossExpVoice
-- Decompile time: 0.42 ms

return function() -- Line: 1
    return game:GetEngineFeature("EnableCrossExpVoice") and game:GetEngineFeature("VoiceChatSupported")
end