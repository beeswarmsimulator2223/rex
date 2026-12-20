-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.Hooks.useMediaGalleryVideoAnalytics
-- Decompile time: 5.23 ms

local Parent = script:FindFirstAncestor("MediaGallery").Parent
local React = require(Parent.React)
local LoggingProtocol = require(Parent.LoggingProtocol)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local discoveryVideoPlayEvent = DiscoveryAnalytics.Events.discoveryVideoPlayEvent
local discoveryVideoEndEvent = DiscoveryAnalytics.Events.discoveryVideoEndEvent
local VideoUtils = require(Parent.VideoUtils)
local VideoActions = VideoUtils.AnalyticsEnums.VideoActions
local VideoLogger = VideoUtils.VideoLogger
local reportWarning = DiscoveryAnalytics.Points.reportWarning
local FFlagLuaAppDiscoveryMomentVideoTelemetry = (require(Parent.SharedFlags)).FFlagLuaAppDiscoveryMomentVideoTelemetry

return function(a1, a2, a3)
    -- Line: 29
    -- upvalues: React (val), reportWarning (val), LoggingProtocol (val), discoveryVideoPlayEvent (val)
    -- upvalues: FFlagLuaAppDiscoveryMomentVideoTelemetry (val), VideoLogger (val), VideoActions (val)
    -- upvalues: discoveryVideoEndEvent (val)
    -- types: a1: string, a2: string?, a3: table?
    local v1 = {a1, a2, a3}
    local u10 = React.useCallback(
        function(a1_2, a2_2)
            -- Line: 30
            -- upvalues: a3 (val), reportWarning (upval), LoggingProtocol (upval), discoveryVideoPlayEvent (upval)
            -- upvalues: a1 (val), a2 (val), FFlagLuaAppDiscoveryMomentVideoTelemetry (upval)
            -- types: a1_2: number?, a2_2: string?
            if a1_2 and a3 then
                local v1 = a3[a1_2]

                if not v1 then
                    reportWarning(LoggingProtocol.default, "EventLogging", "reportVideoPlay requires a valid entry")
                    return
                end

                if not v1.videoId then
                    reportWarning(LoggingProtocol.default, "EventLogging", "reportVideoPlay requires a valid videoAssetId")
                end

                local v2 = discoveryVideoPlayEvent
                local v3 = {
                    videoAssetId = v1.videoId,
                    videoPlaybackSessionId = a2_2 or "INVALID_SESSION_ID",
                    universeId = a1,
                    rootPlaceId = a2,
                }
                v3.isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then
                    nil
                else
                    v1.isMoment == true

                v2("GameDetails", v3)
            end
        end,
        v1
    )
    local v2 = {a1, a3}
    local u17 = React.useCallback(
        function(a1_2, a2, a3_2, a4)
            -- Line: 55
            -- upvalues: a3 (val), reportWarning (upval), LoggingProtocol (upval), VideoLogger (upval)
            -- upvalues: VideoActions (upval), a1 (val)
            -- types: a1_2: number?, a2: string?, a3_2: number, a4: number
            if a1_2 and a3 then
                local v1 = a3[a1_2]

                if not v1 then
                    reportWarning(LoggingProtocol.default, "EventLogging", "reportVideoLoad requires a valid entry")
                    return
                end

                if not v1.videoId then
                    reportWarning(LoggingProtocol.default, "EventLogging", "reportVideoLoad requires a valid videoAssetId")
                end

                VideoLogger.reportVideoAction(
                    VideoActions.load,
                    "GameDetails",
                    {
                        source = "MediaGallery",
                        videoAssetId = v1.videoId,
                        sourceId = a1,
                        playbackSessionId = a2 or "INVALID_SESSION_ID",
                    },
                    {loadTime = a4}
                )
            end
        end,
        v2
    )
    local v3 = {a1, a3}
    local u24 = React.useCallback(
        function(a1_2, a2, a3_2)
            -- Line: 82
            -- upvalues: a3 (val), VideoLogger (upval), VideoActions (upval), a1 (val)
            -- types: a1_2: number?, a2: string?, a3_2: boolean
            if a1_2 and a3 then
                local v1 = a3[a1_2]

                if v1 and v1.videoId then
                    VideoLogger.reportVideoAction(
                        VideoActions.volume,
                        "GameDetails",
                        {
                            source = "MediaGallery",
                            videoAssetId = v1.videoId,
                            sourceId = a1,
                            playbackSessionId = a2 or "INVALID_SESSION_ID",
                            volumeLevel = if not a3_2 then 1 else 0,
                        }
                    )
                end
            end
        end,
        v3
    )
    local v4 = {a1, a2, a3}
    local u32 = React.useCallback(
        function(a1_2, a2_2, a3_2, a4, a5)
            -- Line: 102
            -- upvalues: a3 (val), reportWarning (upval), LoggingProtocol (upval), discoveryVideoEndEvent (upval)
            -- upvalues: a1 (val), a2 (val), FFlagLuaAppDiscoveryMomentVideoTelemetry (upval)
            -- types: a1_2: number?, a2_2: string, a3_2: string?, a4: number, a5: string?
            if a1_2 and a3 then
                local v1 = a3[a1_2]

                if not v1 then
                    reportWarning(LoggingProtocol.default, "EventLogging", "reportVideoEnd requires a valid entry")
                    return
                end

                if not v1.videoId then
                    reportWarning(LoggingProtocol.default, "EventLogging", "reportVideoEnd requires a valid videoAssetId")
                end

                local v2 = discoveryVideoEndEvent
                local v3 = {
                    videoAssetId = v1.videoId,
                    videoPlaybackSessionId = a3_2 or "INVALID_SESSION_ID",
                    endReason = a2_2,
                    playbackTime = a4,
                    universeId = a1,
                    rootPlaceId = a2,
                    targetUniverseId = a5,
                }
                v3.isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then
                    nil
                else
                    v1.isMoment == true

                v2("GameDetails", v3)
            end
        end,
        v4
    )

    return (React.useMemo(
        function() -- Line: 137; upvalues: u10 (val), u17 (val), u24 (val), u32 (val)
            return {
                reportVideoPlay = u10,
                reportVideoLoad = u17,
                reportVideoMute = u24,
                reportVideoEnd = u32,
            }
        end,
        {u10, u17, u24, u32}
    ))
end