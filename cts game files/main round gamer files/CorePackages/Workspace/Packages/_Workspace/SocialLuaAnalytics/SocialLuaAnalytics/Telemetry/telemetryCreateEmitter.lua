-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Telemetry.telemetryCreateEmitter
-- Decompile time: 2.15 ms

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
require(script.Parent.telemetryNewConfig)

local fireTelemetry = require(SocialLuaAnalytics.Analytics.FireEvent.fireTelemetry)

return function(a1) -- Line: 44; upvalues: fireTelemetry (val); types: a1: table
    local shouldUseTelemetryService = if a1.shouldUseTelemetryService == nil then
        true
    else
        a1.shouldUseTelemetryService

    local function emitTelemetry(a1_2, a2)
        -- Line: 49
        -- upvalues: fireTelemetry (upval), a1 (val), shouldUseTelemetryService (val)
        return fireTelemetry({
            telemetryImpl = a1.telemetryImpl,
            eventList = {defaults = a1.defaultTelemetryConfig, [a1_2.name] = a1_2},
            loggerImpl = a1.loggerImpl,
            shouldUseTelemetryService = shouldUseTelemetryService,
            telemetryServiceImpl = a1.telemetryServiceImpl,
        })(
            a1_2.name,
            a2,
            if not a1.getSharedInfo then {} else a1.getSharedInfo(),
            a1_2.eventStreamCtx
        )
    end

    return {
        emit = emitTelemetry,
        fireAnalyticsEvent = emitTelemetry,
        getSharedInfo = a1.getSharedInfo,
    }
end