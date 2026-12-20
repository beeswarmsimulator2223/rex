-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.sendSduiFeedImpressions
-- Decompile time: 3.14 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("UnifiedLogging").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u24 = {
    eventName = "sduiFeedImpressions",
    description = "Feed-level section impressions for SDUI feed containers (e.g. SduiVerticalFeed)",
    backends = {"EventIngest"},
    throttlingPercentage = game:DefineFastInt("LuaAppFeedImpressionsHundredthsPercent", 10000),
}
u24.lastUpdated = {26, 5, 11}
local u37 = t.strictInterface({
    pageContext = t.string,
    feedItemPositions = t.string,
    feedCollectionIds = t.string,
    feedComponentTypes = t.string,
})

return function(a1, a2, a3, a4)
    -- Line: 26
    -- upvalues: DiscoveryEventErrorLogger (val), u37 (val), TelemetryService (val), u24 (val)
    -- types: a1: table, a2: table, a3: table, a4: string
    if #a1 == 0 then
        return
    end

    if #a1 == #a2 and #a1 == #a3 then
        local v1 = {
            pageContext = a4,
            feedItemPositions = table.concat(a1, ","),
            feedCollectionIds = table.concat(a2, ","),
            feedComponentTypes = table.concat(a3, ","),
        }
        local v2, v3 = u37(v1)

        if not v2 then
            DiscoveryEventErrorLogger.reportError("SduiFeedImpressionsEventInvalidInterface", v3)
            return
        end

        TelemetryService:LogEvent(
            u24,
            {
                eventContext = a4,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = v1,
            }
        )

        return
    end

    DiscoveryEventErrorLogger.reportError(
        "SendSduiFeedImpressionsArrayLengthMismatch",
        ("feedItemPositions (%*), feedCollectionIds (%*), and feedComponentTypes (%*) must have equal length"):format(#a1, #a2, #a3),
        {
            feedItemPositionsCount = #a1,
            feedCollectionIdsCount = #a2,
            feedComponentTypesCount = #a3,
        }
    )
end