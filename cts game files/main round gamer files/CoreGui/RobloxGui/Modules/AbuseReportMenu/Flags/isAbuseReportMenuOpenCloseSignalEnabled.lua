-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Flags.isAbuseReportMenuOpenCloseSignalEnabled
-- Decompile time: 0.42 ms

game:DefineFastFlag("AbuseReportMenuOpenCloseSignal", false)
return function() -- Line: 3
    if not game:GetEngineFeature("AbuseReportMenuOpenCloseSignal") then
        return false
    end

    return game:GetFastFlag("AbuseReportMenuOpenCloseSignal")
end