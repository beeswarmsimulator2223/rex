-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.Video.discoveryVideoPlayEvent
-- Decompile time: 2.46 ms

local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local t = require(Parent.t)
local getVideoEventParamsValidator = require(script.Parent.getVideoEventParamsValidator)
local VideoEventInterfaceKey = require(script.Parent.VideoEventInterfaceKey)
local v1 = game:DefineFastInt("DiscoveryVideoPlayEventHundredthsPercent", 0)
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppDiscoveryMomentVideoTelemetry = (require(Parent.SharedFlags)).FFlagLuaAppDiscoveryMomentVideoTelemetry
local v2 = t.strictInterface({
    videoAssetId = t.string,
    videoPlaybackSessionId = t.string,
    universeId = t.string,
    rootPlaceId = t.string,
    gameSetTypeId = t.optional(t.string),
    sortPos = t.optional(t.number),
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
        gameSetTypeId = t.optional(t.string),
        sortPos = t.optional(t.number),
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
        universeId = t.string,
        rootPlaceId = t.string,
        gameSetTypeId = t.optional(t.string),
        sortPos = t.optional(t.number),
        nativeAdData = t.string,
        tileType = t.string,
        contentType = t.optional(t.string),
    })
local u109 = {[VideoEventInterfaceKey.DefaultGameTile] = v2}
local v5 = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else v3
u109[VideoEventInterfaceKey.OneByTwoTileAdLink] = v5
v5 = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else v4
u109[VideoEventInterfaceKey.OneByTwoTileGame] = v5
local u135 = {
    eventName = "discoveryVideoPlay",
    description = "Fire when discovery video playback session starts",
    links = "",
}
u135.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u135.throttlingPercentage = v1
u135.lastUpdated = {25, 4, 23}

return function(a1, a2)
    -- Line: 78
    -- upvalues: getVideoEventParamsValidator (val), u109 (val), DiscoveryEventErrorLogger (val), LoggingProtocol (val)
    -- upvalues: u135 (val)
    -- types: a2: table
    local v1 = getVideoEventParamsValidator(a2)
    local v2 = u109[v1]

    if v2 ~= nil then
        local v3, v4 = v2(a2)

        if not v3 then
            DiscoveryEventErrorLogger.reportError("DiscoveryVideoPlayEventInvalidInterface", v4)
        end
    else
        DiscoveryEventErrorLogger.reportError(
            "DiscoveryVideoPlayEventMissingInterface",
            "No validator registered for video event interface key",
            {interfaceKey = v1}
        )
    end

    LoggingProtocol.default:logRobloxTelemetryEvent(
        u135,
        {
            Enum.TelemetryStandardizedField.AddSessionInfo,
            Enum.TelemetryStandardizedField.AddOsInfo,
        },
        a2,
        a1
    )
end