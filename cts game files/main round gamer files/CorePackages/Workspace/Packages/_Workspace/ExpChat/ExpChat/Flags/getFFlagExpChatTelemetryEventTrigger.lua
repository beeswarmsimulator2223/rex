-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Flags.getFFlagExpChatTelemetryEventTrigger
-- Decompile time: 0.46 ms

game:DefineFastFlag("ExpChatTelemetryEventTrigger3", false)
return function() -- Line: 3
    return game:GetFastFlag("ExpChatTelemetryEventTrigger3")
        and game:GetEngineFeature("ExpChatTelemetryEventTrigger")
end