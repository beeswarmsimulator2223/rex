-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameShareExperienceLink
-- Decompile time: 2.16 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppAddUniverseIdToEngagementEvents = (require(Parent.SharedFlags)).FFlagLuaAppAddUniverseIdToEngagementEvents
local u27 = game:DefineFastInt("GameShareExperienceLinkThrottleHundrethsPercent", 10000)
local u52 = t.strictInterface({
    placeId = t.string,
    uid = t.string,
    ctx = t.string,
    shortShareLinkFailed = t.optional(t.boolean),
    shareToAppsflyer = t.optional(t.boolean),
    stamp = t.optional(t.string),
    linkId = t.optional(t.string),
    targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else t.optional(t.string),
})

return function(a1, a2)
    -- Line: 25
    -- upvalues: u52 (val), DiscoveryEventErrorLogger (val), u27 (val), TelemetryService (val)
    -- types: a2: string
    local v1, v2 = u52(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("GameShareExperienceLinkInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        {
            eventName = "shareExperienceLink",
            description = "User has shared an experience link",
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