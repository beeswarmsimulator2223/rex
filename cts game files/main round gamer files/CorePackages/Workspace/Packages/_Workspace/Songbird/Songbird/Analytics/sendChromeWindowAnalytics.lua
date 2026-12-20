-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Analytics.sendChromeWindowAnalytics
-- Decompile time: 1.98 ms

local Songbird = script:FindFirstAncestor("Songbird")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Cryo = require(Songbird.Parent.Cryo)
local LoggingProtocol = require(Songbird.Parent.LoggingProtocol)

require(Songbird.types)

local getFIntSongbirdTelemetryThrottle = require(Songbird.Flags.getFIntSongbirdTelemetryThrottle)
local default = LoggingProtocol.default
local u26 = {
    eventName = "NowPlayingChromeWindowAnalytics",
    description = " Now Playing Chrome Window UI related analytics ",
    links = "https://roblox.atlassian.net/wiki/x/I4Fcqw",
}
u26.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u26.throttlingPercentage = getFIntSongbirdTelemetryThrottle()
u26.lastUpdated = {24, 12, 10}

return function(a1) -- Line: 30; upvalues: RbxAnalyticsService (val), Cryo (val), default (val), u26 (val)
    default:logRobloxTelemetryEvent(
        u26,
        nil,
        (Cryo.Dictionary.join(
            a1,
            {
                placeid = tostring(game.PlaceId),
                sessionid = RbxAnalyticsService:GetSessionId(),
                universeid = tostring(game.GameId),
            }
        ))
    )
    return nil
end