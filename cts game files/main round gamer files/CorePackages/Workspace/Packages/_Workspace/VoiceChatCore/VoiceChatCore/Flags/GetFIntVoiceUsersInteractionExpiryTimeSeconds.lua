-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.Flags.GetFIntVoiceUsersInteractionExpiryTimeSeconds
-- Decompile time: 1.92 ms

game:DefineFastInt("VoiceUsersInteractionExpiryTimeSeconds", 600)
return function() -- Line: 3
    return game:GetFastInt("VoiceUsersInteractionExpiryTimeSeconds")
end