-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameDetailsSubpage
-- Decompile time: 0.85 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local u23 = game:DefineFastInt("GameDetailsSubpageThrottleHundrethsPercent", 10000)
local u34 = t.strictInterface({
    universeId = t.string,
    placeId = t.string,
    subpage = t.string,
    action = t.optional(t.string),
    uid = t.string,
    ctx = t.string,
})

return function(a1, a2)
    -- Line: 20
    -- upvalues: u34 (val), DiscoveryEventErrorLogger (val), u23 (val), TelemetryService (val)
    -- types: a2: string
    local v1, v2 = u34(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("GameDetailsSubpageInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        {
            eventName = "gameDetailsSubpage",
            description = "User has navigated to a game details subpage",
            backends = {"EventIngest"},
            throttlingPercentage = u23,
            lastUpdated = {25, 11, 11},
        },
        {
            eventContext = a2,
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end