-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.querySuggestionClicked
-- Decompile time: 1.80 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u24 = {
    eventName = "querySuggestionClicked",
    description = "User clicked a query suggestion",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("QuerySuggestionClickedEventThrottlingHundredthsPercent", 10000),
}
u24.lastUpdated = {26, 8, 13}
local u44 = t.strictInterface({
    pos = t.optional(t.number),
    sortPos = t.optional(t.number),
    sortId = t.optional(t.string),
    queryText = t.string,
    componentType = t.string,
})

return function(a1, a2)
    -- Line: 35
    -- upvalues: u44 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u24 (val)
    -- types: a1: string, a2: table
    local v1, v2 = u44(a2)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("QuerySuggestionClickedInvalidInterface", v2)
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