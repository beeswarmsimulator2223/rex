-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagDisableLegacyChatSimpleUnreadMessageCount
-- Decompile time: 0.37 ms

game:DefineFastFlag("DisableLegacyChatSimpleUnreadMessageCount", false)
return function() -- Line: 3
    return game:GetFastFlag("DisableLegacyChatSimpleUnreadMessageCount")
end