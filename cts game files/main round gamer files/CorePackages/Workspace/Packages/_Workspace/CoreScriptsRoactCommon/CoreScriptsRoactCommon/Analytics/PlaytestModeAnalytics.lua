-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Analytics.PlaytestModeAnalytics
-- Decompile time: 1.79 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("CoreScriptsRoactCommon")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local EngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local u24 = {
    eventName = "playtest_mode_enabled",
    description = "Fires once when playtest mode becomes enabled for the local player",
}
u24.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u24.throttlingPercentage = game:DefineFastInt("PlaytestModeEnabledEventThrottleHundredthsPercent", 10000)
u24.lastUpdated = {2026, 7, 23}

local function _logEventWithStandardizedFields(a1, a2)
    -- Line: 26
    -- upvalues: EngineFeature (val), RbxAnalyticsService (val), TelemetryService (val)
    -- types: a2: table?
    local v1 = {
        Enum.TelemetryStandardizedField.AddPlaceId,
        Enum.TelemetryStandardizedField.AddUniverseId,
        Enum.TelemetryStandardizedField.AddSessionInfo,
    }
    local v2 = a2 or {}

    if not EngineFeature then
        v2.playsessionid = RbxAnalyticsService:GetPlaySessionId()
    else
        table.insert(v1, Enum.TelemetryStandardizedField.AddPlaySessionId)
    end

    TelemetryService:LogEvent(
        a1,
        {standardizedFields = v1, customFields = v2}
    )
end

return {
    logPlaytestModeEnabled = function(a1) -- Line: 46; upvalues: _logEventWithStandardizedFields (val), u24 (val); types: a1: string
        _logEventWithStandardizedFields(
            u24,
            {reason = a1}
        )
    end,
}