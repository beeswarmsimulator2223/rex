-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameFavorite
-- Decompile time: 2.50 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppAddUniverseIdToEngagementEvents = (require(Parent.SharedFlags)).FFlagLuaAppAddUniverseIdToEngagementEvents
local u27 = game:DefineFastInt("GameFavoriteThrottleHundrethsPercent", 10000)
local u48 = t.strictInterface({
    placeId = t.string,
    state = t.union(t.literal("on"), t.literal("off")),
    ctx = t.string,
    uid = t.string,
    targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else t.optional(t.string),
})

return function(a1, a2)
    -- Line: 21
    -- upvalues: u48 (val), DiscoveryEventErrorLogger (val), u27 (val), TelemetryService (val)
    -- types: a2: string
    local v1, v2 = u48(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("GameFavoriteInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        {
            eventName = "favorite",
            description = "User has favorited/unfavorited a game",
            backends = {"EventIngest"},
            throttlingPercentage = u27,
            lastUpdated = {25, 11, 11},
        },
        {
            eventContext = a2,
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            customFields = a1,
        }
    )
end