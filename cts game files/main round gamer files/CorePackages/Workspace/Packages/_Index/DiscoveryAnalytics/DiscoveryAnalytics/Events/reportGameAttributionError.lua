-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.reportGameAttributionError
-- Decompile time: 0.98 ms

local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local Parent = DiscoveryAnalytics.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local t = require(Parent.t)
local reportWarning = require(DiscoveryAnalytics.Points.reportWarning)
local v1 = game:DefineFastInt("LuaAppGameAttributionErrorEventThrottleHundrethsPercent", 0)
local u39 = t.strictInterface({
    errorType = t.string,
    clickedUniverseId = t.string,
    universeId = t.optional(t.string),
    gameSetTypeId = t.optional(t.string),
    gameSetTargetId = t.optional(t.string),
    sortIndex = t.number,
    sortEntryIndex = t.optional(t.number),
})
local u40 = {eventName = "GameAttributionError", description = "Tracks failures to resolve game attribution errors"}
u40.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u40.throttlingPercentage = v1
u40.lastUpdated = {25, 7, 30}

return function(a1, a2) -- Line: 36; upvalues: u39 (val), reportWarning (val), LoggingProtocol (val), u40 (val)
    local v1, v2 = u39(a2)

    if not v1 then
        reportWarning(LoggingProtocol.default, "EventLogging", v2)
    end

    LoggingProtocol.default:logRobloxTelemetryEvent(
        u40,
        {
            Enum.TelemetryStandardizedField.AddSessionInfo,
            Enum.TelemetryStandardizedField.AddOsInfo,
        },
        a2,
        a1
    )
end