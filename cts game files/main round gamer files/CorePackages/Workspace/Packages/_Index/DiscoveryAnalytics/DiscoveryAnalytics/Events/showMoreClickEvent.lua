-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.showMoreClickEvent
-- Decompile time: 0.84 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u24 = {
    eventName = "showMoreClick",
    description = "User clicked the show more button to reveal additional rows in a home game grid",
    backends = {"EventIngest", "Points"},
    throttlingPercentage = game:DefineFastInt("LuaAppShowMoreClickEventThrottlingHundredthsPercent", 10000),
}
u24.lastUpdated = {26, 5, 12}
local u40 = t.strictInterface({
    topicId = t.string,
    sortIndex = t.number,
    previousVisibleRows = t.number,
    newVisibleRows = t.number,
    visibleRowsPerReveal = t.number,
    totalNumberOfRows = t.number,
})

return function(a1, a2)
    -- Line: 28
    -- upvalues: u40 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u24 (val)
    local v1, v2 = u40(a2)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("ShowMoreClickEventInvalidInterface", v2)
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