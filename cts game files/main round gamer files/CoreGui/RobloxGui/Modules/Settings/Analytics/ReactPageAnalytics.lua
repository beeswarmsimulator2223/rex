-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Analytics.ReactPageAnalytics
-- Decompile time: 2.72 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local TelemetryService = game:GetService("TelemetryService")
local LoggingProtocol = require(CorePackages.Workspace.Packages.LoggingProtocol)
local EngineFeature = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local v1 = game:DefineFastInt("OpenReactPageThrottleHundredthsPercent", 0)
local v2 = game:DefineFastInt("CloseReactPageThrottleHundredthsPercent", 0)
local u37 = {}
u37.__index = u37
u37.configs = {
    openPage = {
        eventName = "ingame_menu_action",
        description = "Fires when a React menu page is opened",
        backends = {LoggingProtocol.TelemetryBackends.EventIngest},
        throttlingPercentage = v1,
        lastUpdated = {2025, 9, 23},
    },
    closePage = {
        eventName = "ingame_menu_action",
        description = "Fires when a React menu page is closed",
        backends = {LoggingProtocol.TelemetryBackends.EventIngest},
        throttlingPercentage = v2,
        lastUpdated = {2025, 9, 23},
    },
}

function u37.new() -- Line: 52; upvalues: u37 (val)
    return (setmetatable(
        {},
        u37
    ))
end

function u37._logEventWithStandardizedFields(a1, a2, a3, a4)
    -- Line: 57
    -- upvalues: EngineFeature (val), RbxAnalyticsService (val), TelemetryService (val)
    -- types: a1: table, a3: string, a4: table?
    local v1 = {
        Enum.TelemetryStandardizedField.AddPlaceId,
        Enum.TelemetryStandardizedField.AddUniverseId,
        Enum.TelemetryStandardizedField.AddSessionInfo,
    }
    local v2 = a4 or {}

    if not EngineFeature then
        v2.playsessionid = RbxAnalyticsService:GetPlaySessionId()
    else
        table.insert(v1, Enum.TelemetryStandardizedField.AddPlaySessionId)
    end

    TelemetryService:LogEvent(
        a2,
        {eventContext = a3, standardizedFields = v1, customFields = v2}
    )
end

function u37.openPage(a1, a2) -- Line: 78; types: a1: table, a2: string
    a1:_logEventWithStandardizedFields(a1.configs.openPage, (("open_%*_page"):format(a2)))
end

function u37.closePage(a1, a2) -- Line: 83; types: a1: table, a2: string
    a1:_logEventWithStandardizedFields(a1.configs.closePage, (("close_%*_page"):format(a2)))
end

return u37