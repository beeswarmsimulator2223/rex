-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Analytics.sendAudioPlayerAnalytics
-- Decompile time: 2.30 ms

local Songbird = script:FindFirstAncestor("Songbird")
local LoggingProtocol = require(Songbird.Parent.LoggingProtocol)

require(Songbird.Analytics.AnalyticActions)

local getFIntSongbirdTelemetryThrottle = require(Songbird.Flags.getFIntSongbirdTelemetryThrottle)
local u17 = {
    eventName = "AudioPlayerEvents",
    description = " Analytics for AudioPlayer component to track playback, favoriting, and reporting flows ",
    links = "",
}
u17.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u17.throttlingPercentage = getFIntSongbirdTelemetryThrottle()
u17.lastUpdated = {25, 10, 24}

local function createCounterEventConfig(a1)
    -- Line: 23
    -- upvalues: u17 (val), LoggingProtocol (val)
    -- types: a1: string
    return {
        eventName = ("%*_%*"):format(u17.eventName, a1),
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        throttlingPercentage = u17.throttlingPercentage,
        lastUpdated = u17.lastUpdated,
        description = u17.description,
        links = u17.links,
    }
end

return function(a1)
    -- Line: 45
    -- upvalues: createCounterEventConfig (val), LoggingProtocol (val), u17 (val)
    -- types: a1: table
    local v1 = createCounterEventConfig(a1.action)
    LoggingProtocol.default:logRobloxTelemetryEvent(u17, nil, a1)
    LoggingProtocol.default:logRobloxTelemetryCounter(v1, 1)
end