-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.Video.discoveryVideoEndEvent
-- Decompile time: 2.67 ms

local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local t = require(Parent.t)
local getVideoEventParamsValidator = require(script.Parent.getVideoEventParamsValidator)
local VideoEventInterfaceKey = require(script.Parent.VideoEventInterfaceKey)
local v1 = game:DefineFastInt("DiscoveryVideoEndEventHundredthsPercent", 0)
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppDiscoveryMomentVideoTelemetry = (require(Parent.SharedFlags)).FFlagLuaAppDiscoveryMomentVideoTelemetry
local v2 = t.strictInterface({
    videoAssetId = t.string,
    videoPlaybackSessionId = t.string,
    endReason = t.string,
    playbackTime = t.number,
    universeId = t.string,
    rootPlaceId = t.string,
    gameSetTypeId = t.optional(t.string),
    sortPos = t.optional(t.number),
    targetUniverseId = t.optional(t.string),
    nativeAdData = t.optional(t.string),
    tileType = t.optional(t.string),
    contentType = t.optional(t.string),
    isMoment = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else t.optional(t.boolean),
})
local v3 = if not FFlagLuaAppEnableNxMRoduxApportioning then
    nil
else
    t.strictInterface({
        videoAssetId = t.string,
        videoPlaybackSessionId = t.string,
        endReason = t.string,
        playbackTime = t.number,
        gameSetTypeId = t.optional(t.string),
        sortPos = t.optional(t.number),
        targetUniverseId = t.optional(t.string),
        nativeAdData = t.string,
        tileType = t.string,
        contentType = t.optional(t.string),
    })
local v4 = if not FFlagLuaAppEnableNxMRoduxApportioning then
    nil
else
    t.strictInterface({
        videoAssetId = t.string,
        videoPlaybackSessionId = t.string,
        endReason = t.string,
        playbackTime = t.number,
        universeId = t.string,
        rootPlaceId = t.string,
        gameSetTypeId = t.optional(t.string),
        sortPos = t.optional(t.number),
        targetUniverseId = t.optional(t.string),
        nativeAdData = t.string,
        tileType = t.string,
        contentType = t.optional(t.string),
    })
local u124 = {[VideoEventInterfaceKey.DefaultGameTile] = v2}
local v5 = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else v3
u124[VideoEventInterfaceKey.OneByTwoTileAdLink] = v5
v5 = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else v4
u124[VideoEventInterfaceKey.OneByTwoTileGame] = v5
local u150 = {eventName = "discoveryVideoEnd", description = "Fire when discovery video stops playing", links = ""}
u150.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u150.throttlingPercentage = v1
u150.lastUpdated = {25, 4, 23}

return function(a1, a2)
    -- Line: 88
    -- upvalues: getVideoEventParamsValidator (val), u124 (val), DiscoveryEventErrorLogger (val), LoggingProtocol (val)
    -- upvalues: u150 (val)
    -- types: a2: table
    local v1 = getVideoEventParamsValidator(a2)
    local v2 = u124[v1]

    if v2 ~= nil then
        local v3, v4 = v2(a2)

        if not v3 then
            DiscoveryEventErrorLogger.reportError("DiscoveryVideoEndEventInvalidInterface", v4)
        end
    else
        DiscoveryEventErrorLogger.reportError(
            "DiscoveryVideoEndEventMissingInterface",
            "No validator registered for video event interface key",
            {interfaceKey = v1}
        )
    end

    LoggingProtocol.default:logRobloxTelemetryEvent(
        u150,
        {
            Enum.TelemetryStandardizedField.AddSessionInfo,
            Enum.TelemetryStandardizedField.AddOsInfo,
        },
        a2,
        a1
    )
end