-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.getFFlagExpChatUseUpdatedMessageRendered
-- Decompile time: 0.53 ms

game:DefineFastFlag("ExpChatUseUpdatedMessageRendered", false)
return function() -- Line: 3
    return game:GetFastFlag("ExpChatUseUpdatedMessageRendered")
        and game:GetEngineFeature("ExpChatAddMessageRenderedSurfaceFields")
end