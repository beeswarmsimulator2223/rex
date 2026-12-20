-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.telemetryEmitter
-- Decompile time: 0.45 ms

local Parent = script:FindFirstAncestor("MomentsCommon").Parent
return (require(Parent.SocialLuaAnalytics)).Telemetry.createEmitter({
    shouldUseTelemetryService = true,
    telemetryImpl = (require(Parent.LoggingProtocol)).default,
    defaultTelemetryConfig = {throttlingThousandths = 10000, links = ""},
    getSharedInfo = function() -- Line: 33
        return {}
    end,
})