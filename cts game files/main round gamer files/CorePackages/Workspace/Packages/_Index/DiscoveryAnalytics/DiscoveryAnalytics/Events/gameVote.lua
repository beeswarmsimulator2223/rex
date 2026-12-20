-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameVote
-- Decompile time: 1.47 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local FFlagLuaAppAddUniverseIdToEngagementEvents = (require(Parent.SharedFlags)).FFlagLuaAppAddUniverseIdToEngagementEvents
local u27 = game:DefineFastInt("GameVoteThrottleHundrethsPercent", 0)
local u61 = t.strictInterface({
    placeId = t.string,
    vote = t.union(t.literal("UpVoted"), t.literal("DownVoted"), t.literal("NotVoted")),
    prevVote = t.union(t.literal("UpVoted"), t.literal("DownVoted"), t.literal("NotVoted")),
    uid = t.string,
    targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else t.optional(t.string),
})

return function(a1, a2)
    -- Line: 21
    -- upvalues: u61 (val), DiscoveryEventErrorLogger (val), u27 (val), TelemetryService (val)
    -- types: a2: string
    local v1, v2 = u61(a1)

    if not v1 then
        DiscoveryEventErrorLogger.reportError("GameVoteInvalidInterface", v2)
    end

    TelemetryService:LogEvent(
        {
            eventName = "vote",
            description = "User has voted on a game",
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