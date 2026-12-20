-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.Flags.GetFFlagDebugVoiceChatMicPermissionCliBypass
-- Decompile time: 1.94 ms

game:DefineFastFlag("DebugVoiceChatMicPermissionCliBypass", false)
return function() -- Line: 3
    return game:GetFastFlag("DebugVoiceChatMicPermissionCliBypass")
end