-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameCopyExperienceLink
-- Decompile time: 1.74 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppAddUniverseIdToEngagementEvents = (require(Parent.SharedFlags)).FFlagLuaAppAddUniverseIdToEngagementEvents
local u27 = game:DefineFastInt("GameCopyExperienceLinkThrottleHundrethsPercent", 10000)
local u43 = t.strictInterface({
    placeId = t.string,
    uid = t.string,
    ctx = t.string,
    stamp = t.optional(t.string),
    targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else t.optional(t.string),
})

return function(a1, a2)
    -- Line: 22
    -- upvalues: u43 (val), DiscoveryEventErrorLogger (val), u27 (val), TelemetryService (val)
    -- types: a2: string
    local v1, v2 = u43(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("GameCopyExperienceLinkInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        {
            eventName = "copyExperienceLink",
            description = "User has copied an experience link",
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