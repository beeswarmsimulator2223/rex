-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagAbuseReportAnalyticsHasLaunchData
-- Decompile time: 0.39 ms

game:DefineFastFlag("LuaAppAbuseReportAnalyticsHasLaunchData", false)
return function() -- Line: 3
    return game:GetFastFlag("LuaAppAbuseReportAnalyticsHasLaunchData")
end