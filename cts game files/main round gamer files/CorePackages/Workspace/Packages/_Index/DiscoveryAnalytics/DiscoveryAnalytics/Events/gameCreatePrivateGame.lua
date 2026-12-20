-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameCreatePrivateGame
-- Decompile time: 0.91 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local v1 = game:DefineFastInt("GameCreatePrivateGameThrottleHundrethsPercent", 10000)
local u29 = t.strictInterface({placeId = t.string, uid = t.string, ctx = t.string})
local u30 = {
    eventName = "createPrivateGame",
    description = "User opened create private server flow from experience details overflow",
    backends = {"EventIngest"},
    throttlingPercentage = v1,
}
u30.lastUpdated = {26, 4, 29}
local u37 = {Enum.TelemetryStandardizedField.AddSessionInfo}

return function(a1, a2)
    -- Line: 29
    -- upvalues: u29 (val), DiscoveryEventErrorLogger (val), TelemetryService (val), u30 (val), u37 (val)
    -- types: a2: string
    local v1, v2 = u29(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("GameCreatePrivateGameInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        u30,
        {eventContext = a2, standardizedFields = u37, customFields = a1}
    )
end