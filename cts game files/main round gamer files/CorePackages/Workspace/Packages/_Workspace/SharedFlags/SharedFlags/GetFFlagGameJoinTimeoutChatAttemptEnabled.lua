-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagGameJoinTimeoutChatAttemptEnabled
-- Decompile time: 0.36 ms

game:DefineFastFlag("GameJoinTimeoutChatAttemptEnabled", false)
return function() -- Line: 3
    return game:GetFastFlag("GameJoinTimeoutChatAttemptEnabled")
end