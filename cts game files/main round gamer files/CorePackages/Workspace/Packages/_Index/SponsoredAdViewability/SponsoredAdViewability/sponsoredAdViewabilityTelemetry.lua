-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredAdViewability.SponsoredAdViewability.sponsoredAdViewabilityTelemetry
-- Decompile time: 4.60 ms

local TelemetryService = game:GetService("TelemetryService")
require(script.Parent.sponsoredAdViewabilityState)
require(script.Parent.sponsoredAdViewabilityTypes)

local u15 = {
    Enum.TelemetryStandardizedField.AddSessionInfo,
    Enum.TelemetryStandardizedField.AddOsInfo,
}
local u18 = {
    eventName = "SponsoredAdLoad",
    description = "\t\tFires once per served sponsored ad when its tile begins to render on a surface.\n\t",
    backends = {"EventIngest", "Points"},
}
u18.throttlingPercentage = game:DefineFastInt("LuaAppSponsoredAdLoadTelemetryThrottlingHundredthsPercent", 0)
u18.lastUpdated = {26, 6, 11}
local u32 = {
    eventName = "SponsoredAdViewableImpression",
    description = "\t\t\tFires once per IAB viewable-impression milestone reached by a served sponsored ad\n\t\t\t(image: standard 50% / 1s, large 30% / 1s, full 100% / 1s;\n\t\t\tvideo: standard 50% / 2s while playing, full 100% / 1s while playing).\n\t\t",
    backends = {"EventIngest", "Points"},
}
u32.throttlingPercentage = game:DefineFastInt("LuaAppSponsoredAdViewableImpressionTelemetryThrottlingHundredthsPercent", 0)
u32.lastUpdated = {26, 6, 16}
local u46 = {
    eventName = "SponsoredAdUnload",
    description = "\t\tFires once per served sponsored ad when its viewability session reaches a terminal\n\t\tboundary, carrying the session's dwell and in-view duration summary.\n\t",
    backends = {"EventIngest", "Points"},
}
u46.throttlingPercentage = game:DefineFastInt("LuaAppSponsoredAdUnloadTelemetryThrottlingHundredthsPercent", 0)
u46.lastUpdated = {26, 6, 25}
local u60 = {
    eventName = "SponsoredAdVideoProgress",
    description = "\t\t\tFires once for each 0 / 25 / 50 / 75 / 100 video-progress milestone reached\n\t\t\twithin a served sponsored ad session.\n\t\t",
    backends = {"EventIngest", "Points"},
}
u60.throttlingPercentage = game:DefineFastInt("LuaAppSponsoredAdVideoProgressTelemetryThrottlingHundredthsPercent", 0)
u60.lastUpdated = {26, 7, 21}

local function buildGeometryFields(a1) -- Line: 74
    local adSize = a1.adSize
    local viewportBounds = a1.viewportBounds

    return {
        adWidth = if not (0 < adSize.X) then nil else adSize.X,
        adHeight = if not (0 < adSize.Y) then nil else adSize.Y,
        viewportWidth = viewportBounds.max.X - viewportBounds.min.X,
        viewportHeight = viewportBounds.max.Y - viewportBounds.min.Y,
    }
end

return {
    logSponsoredAdLoad = function(a1, a2, a3, a4)
        -- Line: 86
        -- upvalues: buildGeometryFields (val), TelemetryService (val), u18 (val), u15 (val)
        -- types: a3: number
        local v1 = buildGeometryFields(a2)
        local v2 = {
            encryptedAdTrackingData = a1.encryptedAdTrackingData,
            tileType = a1.tileType,
            viewabilitySessionStartTimestampMs = a3,
            adWidth = v1.adWidth,
            adHeight = v1.adHeight,
            viewportWidth = v1.viewportWidth,
            viewportHeight = v1.viewportHeight,
        }

        if a1.mediaType == "video" then
            v2.isFullScreen = a1.isFullscreen == true
        end

        if a4 ~= nil then
            v2.videoLengthMs = a4.videoLengthMs
        end

        TelemetryService:LogEvent(
            u18,
            {standardizedFields = u15, customFields = v2}
        )
    end,
    logSponsoredAdViewableImpression = function(a1, a2) -- Line: 115; upvalues: buildGeometryFields (val), TelemetryService (val), u32 (val), u15 (val)
        local v1 = buildGeometryFields(a2.geometry)
        TelemetryService:LogEvent(
            u32,
            {
                standardizedFields = u15,
                customFields = {
                    encryptedAdTrackingData = a1.encryptedAdTrackingData,
                    tileType = a1.tileType,
                    milestoneLabel = a2.milestoneLabel,
                    viewabilitySessionStartTimestampMs = a2.viewabilitySessionStartTimestampMs,
                    adWidth = v1.adWidth,
                    adHeight = v1.adHeight,
                    viewportWidth = v1.viewportWidth,
                    viewportHeight = v1.viewportHeight,
                    cumulative30PercentInViewDurationMs = a2.cumulative30PercentInViewDurationMs,
                    cumulative50PercentInViewDurationMs = a2.cumulative50PercentInViewDurationMs,
                    cumulative100PercentInViewDurationMs = a2.cumulative100PercentInViewDurationMs,
                    maxContinuous30PercentInViewDurationMs = a2.maxContinuous30PercentInViewDurationMs,
                    maxContinuous50PercentInViewDurationMs = a2.maxContinuous50PercentInViewDurationMs,
                    maxContinuous100PercentInViewDurationMs = a2.maxContinuous100PercentInViewDurationMs,
                    isFullScreen = a2.isFullScreen,
                    videoLengthMs = a2.videoLengthMs,
                    maxAudioLevel = a2.maxAudioLevel,
                    cumulativeInGridViewDurationMs = a2.cumulativeInGridViewDurationMs,
                    cumulativeFullScreenViewDurationMs = a2.cumulativeFullScreenViewDurationMs,
                },
            }
        )
    end,
    logSponsoredAdVideoProgress = function(a1, a2) -- Line: 145; upvalues: buildGeometryFields (val), TelemetryService (val), u60 (val), u15 (val)
        local v1 = buildGeometryFields(a2.geometry)
        TelemetryService:LogEvent(
            u60,
            {
                standardizedFields = u15,
                customFields = {
                    encryptedAdTrackingData = a1.encryptedAdTrackingData,
                    tileType = a1.tileType,
                    isFullScreen = a2.isFullScreen,
                    adWidth = v1.adWidth,
                    adHeight = v1.adHeight,
                    viewportWidth = v1.viewportWidth,
                    viewportHeight = v1.viewportHeight,
                    viewabilitySessionStartTimestampMs = a2.viewabilitySessionStartTimestampMs,
                    cumulative30PercentInViewDurationMs = a2.cumulative30PercentInViewDurationMs,
                    cumulative50PercentInViewDurationMs = a2.cumulative50PercentInViewDurationMs,
                    cumulative100PercentInViewDurationMs = a2.cumulative100PercentInViewDurationMs,
                    maxContinuous30PercentInViewDurationMs = a2.maxContinuous30PercentInViewDurationMs,
                    maxContinuous50PercentInViewDurationMs = a2.maxContinuous50PercentInViewDurationMs,
                    maxContinuous100PercentInViewDurationMs = a2.maxContinuous100PercentInViewDurationMs,
                    videoProgress = a2.videoProgress,
                    videoLengthMs = a2.videoLengthMs,
                    videoCumulativePlaytimeMs = a2.videoCumulativePlaytimeMs,
                    cumulativeAudioPlaybackDurationMs = a2.cumulativeAudioPlaybackDurationMs,
                    cumulative100PercentAudibleTimeMs = a2.cumulative100PercentAudibleTimeMs,
                    maxAudioLevel = a2.maxAudioLevel,
                    audioOnAtEvent = a2.audioOnAtEvent,
                    cumulativeInGridViewDurationMs = a2.cumulativeInGridViewDurationMs,
                    cumulativeFullScreenViewDurationMs = a2.cumulativeFullScreenViewDurationMs,
                },
            }
        )
    end,
    logSponsoredAdUnload = function(a1, a2, a3)
        -- Line: 178
        -- upvalues: buildGeometryFields (val), TelemetryService (val), u46 (val), u15 (val)
        -- types: a3: string
        local v1 = buildGeometryFields(a2.geometry)
        TelemetryService:LogEvent(
            u46,
            {
                standardizedFields = u15,
                customFields = {
                    encryptedAdTrackingData = a1.encryptedAdTrackingData,
                    tileType = a1.tileType,
                    adWidth = v1.adWidth,
                    adHeight = v1.adHeight,
                    viewportWidth = v1.viewportWidth,
                    viewportHeight = v1.viewportHeight,
                    viewabilitySessionStartTimestampMs = a2.viewabilitySessionStartTimestampMs,
                    cumulative30PercentInViewDurationMs = a2.cumulative30PercentInViewDurationMs,
                    cumulative50PercentInViewDurationMs = a2.cumulative50PercentInViewDurationMs,
                    cumulative100PercentInViewDurationMs = a2.cumulative100PercentInViewDurationMs,
                    maxContinuous30PercentInViewDurationMs = a2.maxContinuous30PercentInViewDurationMs,
                    maxContinuous50PercentInViewDurationMs = a2.maxContinuous50PercentInViewDurationMs,
                    maxContinuous100PercentInViewDurationMs = a2.maxContinuous100PercentInViewDurationMs,
                    dwellDurationMs = a2.dwellDurationMs,
                    averagePercentSeen = a2.averagePercentSeen,
                    minPercentSeen = a2.minPercentSeen,
                    maxPercentSeen = a2.maxPercentSeen,
                    averageOnScreenRealEstate = a2.averageOnScreenRealEstate,
                    viewabilitySessionEndTimestampMs = a2.viewabilitySessionEndTimestampMs,
                    unloadReason = a3,
                    isFullScreen = a2.isFullScreen,
                    videoProgress = a2.videoProgress,
                    videoLengthMs = a2.videoLengthMs,
                    videoCumulativePlaytimeMs = a2.videoCumulativePlaytimeMs,
                    cumulativeAudioPlaybackDurationMs = a2.cumulativeAudioPlaybackDurationMs,
                    cumulative100PercentAudibleTimeMs = a2.cumulative100PercentAudibleTimeMs,
                    maxAudioLevel = a2.maxAudioLevel,
                    audioOnAtEvent = a2.audioOnAtEvent,
                    cumulativeInGridViewDurationMs = a2.cumulativeInGridViewDurationMs,
                    cumulativeFullScreenViewDurationMs = a2.cumulativeFullScreenViewDurationMs,
                },
            }
        )
    end,
}