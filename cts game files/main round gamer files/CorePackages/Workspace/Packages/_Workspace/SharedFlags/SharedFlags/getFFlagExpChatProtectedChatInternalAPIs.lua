-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.getFFlagExpChatProtectedChatInternalAPIs
-- Decompile time: 2.48 ms

game:DefineFastFlag("ExpChatUseInternalTextChatAPIs2", false)
return function() -- Line: 12
    return game:GetFastFlag("ExpChatUseInternalTextChatAPIs2")
        and game:GetEngineFeature("TextChatServiceInternalAPIs2")
            and game:GetEngineFeature("TextChatServiceProtectedChatEnabled")
                and game:GetService("TextChatService"):IsProtectedChatEnabled()
end