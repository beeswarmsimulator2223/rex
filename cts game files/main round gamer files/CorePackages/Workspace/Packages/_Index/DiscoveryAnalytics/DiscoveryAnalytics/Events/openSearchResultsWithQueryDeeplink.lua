-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.openSearchResultsWithQueryDeeplink
-- Decompile time: 1.22 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u24 = {
    eventName = "openSearchResultsWithQueryDeeplink",
    description = "User opened Search Results via SDUI OpenSearchResultsWithQuery",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("OpenSearchResultsWithQueryDeeplinkEventThrottlingHundredthsPercent", 10000),
}
u24.lastUpdated = {26, 6, 17}
local u35 = t.strictInterface({kwd = t.string, searchType = t.string})

return function(a1, a2)
    -- Line: 24
    -- upvalues: u35 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u24 (val)
    -- types: a1: string, a2: table
    local v1, v2 = u35(a2)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("OpenSearchResultsWithQueryDeeplinkInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u24,
        {
            eventContext = a1,
            standardizedFields = {
                Enum.TelemetryStandardizedField.AddSessionInfo,
                Enum.TelemetryStandardizedField.AddOsInfo,
            },
            customFields = a2,
        }
    )
end