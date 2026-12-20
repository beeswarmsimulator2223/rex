-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.Analytics.VideoLogger
-- Decompile time: 7.98 ms

local TelemetryService = game:GetService("TelemetryService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local Cryo = require(Parent.Cryo)
local LoggingProtocol = require(Parent.LoggingProtocol)
local reportWarning = require(Parent.DiscoveryAnalytics).Points.reportWarning
local t = require(Parent.t)

require(VideoUtils.Analytics.VideoAnalyticsTypes)

local VideoEngagementEvents = require(VideoUtils.Analytics.Enums).VideoEngagementEvents
local v1 = game:DefineFastInt("VideoEngagementEventHundredthsPercent", 0)
local u40 = {}
local u67 = t.strictInterface({
    videoAssetId = t.string,
    source = t.string,
    sourceId = t.string,
    impressionId = t.optional(t.string),
    playbackSessionId = t.optional(t.string),
    videoAssetDuration = t.optional(t.number),
    isVisible = t.optional(t.boolean),
    isAudible = t.optional(t.boolean),
    isFullscreen = t.optional(t.boolean),
    volumeLevel = t.optional(t.number),
})
local u82 = t.strictInterface({
    loadTime = t.optional(t.number),
    scrubStartTime = t.optional(t.number),
    scrubEndTime = t.optional(t.number),
    destination = t.optional(t.string),
})
local u83 = {
    eventName = "videoEngagementEvent",
    description = "Fire when video engagement event is triggered",
    links = "",
}
u83.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u83.throttlingPercentage = v1
u83.lastUpdated = {25, 6, 25}

return {
    reportVideoAction = function(a1, a2, a3, a4)
        -- Line: 59
        -- upvalues: u67 (val), reportWarning (val), LoggingProtocol (val), u82 (val), Cryo (val)
        -- upvalues: VideoEngagementEvents (val), u40 (val), u83 (val), TelemetryService (val)
        -- types: a2: string?
        local v1
        local v2, v3 = u67(a3)

        if not v2 then
            reportWarning(LoggingProtocol.default, "EventLogging", v3)
        end

        if a4 then
            local v4
            v1, v4 = u82(a4)

            if not v1 then
                reportWarning(LoggingProtocol.default, "EventLogging", v4)
            end
        end

        v1 = Cryo.Dictionary.join(
            a3,
            {videoEngagementEventType = VideoEngagementEvents.VIDEO_ACTION, actionType = a1},
            a4 or u40
        )
        TelemetryService:LogEvent(
            Cryo.Dictionary.join(
                u83,
                {eventContext = a2}
            ),
            {
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
                customFields = v1,
            }
        )
    end,
}