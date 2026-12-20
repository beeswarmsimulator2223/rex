-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.getFFlagExpChatTriggerWindowStatusEvent
-- Decompile time: 0.41 ms

game:DefineFastFlag("ExpChatTriggerWindowStatusEvent", false)
return function() -- Line: 3
    return game:GetFastFlag("ExpChatTriggerWindowStatusEvent")
        and game:GetEngineFeature("ExpChatWindowStateEventUpdate")
end