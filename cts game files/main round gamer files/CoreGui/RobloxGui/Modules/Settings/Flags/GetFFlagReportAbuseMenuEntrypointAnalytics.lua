-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.GetFFlagReportAbuseMenuEntrypointAnalytics
-- Decompile time: 0.44 ms

game:DefineFastFlag("ReportAbuseMenuEntrypointAnalytics", false)
return function() -- Line: 3
    return game:GetFastFlag("ReportAbuseMenuEntrypointAnalytics")
end