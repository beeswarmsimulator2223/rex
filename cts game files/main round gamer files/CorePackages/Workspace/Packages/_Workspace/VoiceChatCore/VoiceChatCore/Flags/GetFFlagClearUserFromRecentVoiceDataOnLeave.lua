-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.Flags.GetFFlagClearUserFromRecentVoiceDataOnLeave
-- Decompile time: 0.79 ms

game:DefineFastFlag("ClearUserFromRecentVoiceDataOnLeave", false)
return function() -- Line: 3
    return game:GetFastFlag("ClearUserFromRecentVoiceDataOnLeave")
end