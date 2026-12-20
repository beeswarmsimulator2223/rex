-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InExperienceSideSheetStore.InExperienceSideSheetStore.Analytics.SidesheetAnalytics
-- Decompile time: 1.68 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local TelemetryService = game:GetService("TelemetryService")
local Parent = (script:FindFirstAncestor("InExperienceSideSheetStore")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local EngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local u24 = {eventName = "sidesheet_closed", description = "Fires when the sidesheet is closed"}
u24.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u24.throttlingPercentage = game:DefineFastInt("SidesheetClosedEventThrottleHundredthsPercent", 10000)
u24.lastUpdated = {2026, 4, 8}

function _logEventWithStandardizedFields(a1, a2)
    -- Line: 26
    -- upvalues: EngineFeature (val), RbxAnalyticsService (val), TelemetryService (val)
    -- types: a2: table?
    local v1 = {
        Enum.TelemetryStandardizedField.AddPlaceId,
        Enum.TelemetryStandardizedField.AddUniverseId,
        Enum.TelemetryStandardizedField.AddSessionInfo,
        Enum.TelemetryStandardizedField.AddOsInfo,
        Enum.TelemetryStandardizedField.AddMemoryInfo,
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

function logSidesheetClosed(a1) -- Line: 48; upvalues: u24 (val); types: a1: string
    _logEventWithStandardizedFields(
        u24,
        {source = a1}
    )
end

return {logSidesheetClosed = logSidesheetClosed}