-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableChatLineReporting
-- Decompile time: 0.58 ms

game:DefineFastFlag("EnableChatLineReporting2", false)
return function() -- Line: 3
    return game:GetFastFlag("EnableChatLineReporting2")
        and game:GetEngineFeature("ChatLineAbuseReportAPIEnabled")
end