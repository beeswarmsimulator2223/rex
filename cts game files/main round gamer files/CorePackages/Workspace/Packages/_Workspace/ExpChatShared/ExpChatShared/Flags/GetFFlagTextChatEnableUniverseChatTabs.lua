-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
-- Decompile time: 0.47 ms

game:DefineFastFlag("TextChatEnableUniverseChatTabs11", false)
return function() -- Line: 3
    return game:GetFastFlag("TextChatEnableUniverseChatTabs11")
        and game:GetEngineFeature("TextChatUniverseChatChannelAllocated")
end