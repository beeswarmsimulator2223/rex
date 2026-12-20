-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.getFFlagChatWindowUseCallbackOptimizations
-- Decompile time: 0.43 ms

game:DefineFastFlag("ChatWindowUseCallbackOptimizations", false)
return function() -- Line: 3
    return game:GetFastFlag("ChatWindowUseCallbackOptimizations")
end