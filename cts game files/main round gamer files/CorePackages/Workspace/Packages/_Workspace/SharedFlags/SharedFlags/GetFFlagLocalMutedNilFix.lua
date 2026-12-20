-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagLocalMutedNilFix
-- Decompile time: 0.42 ms

game:DefineFastFlag("VoiceChatLocalMutedNilFix", false)
return function() -- Line: 3
    return game:GetFastFlag("VoiceChatLocalMutedNilFix")
end