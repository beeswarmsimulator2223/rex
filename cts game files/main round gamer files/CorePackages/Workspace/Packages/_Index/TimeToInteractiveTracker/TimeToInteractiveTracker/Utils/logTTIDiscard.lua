-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.logTTIDiscard
-- Decompile time: 3.82 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local Parent = TimeToInteractiveTracker.Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default

require(TimeToInteractiveTracker.Stores.types)

local navigationEventPrefix = require(TimeToInteractiveTracker.Utils.navigationEventPrefix)
local u18 = {
    eventName = "LuaAppNavTTIDiscarded",
    description = "NavigateTo_ TTI samples dropped instead of sent, labeled by metricName and reason (superseded, backgrounded, joinAttempt, lateFrame). superseded, backgrounded and joinAttempt skip starts that never committed a navigation.",
    links = "",
}
u18.backends = {LoggingProtocol.TelemetryBackends.Counter}
u18.lastUpdated = {2026, 11, 10}

return function(a1, a2)
    -- Line: 22
    -- upvalues: navigationEventPrefix (val), default (val), u18 (val)
    -- types: a1: string
    if (string.sub(a1, 1, #navigationEventPrefix)) ~= navigationEventPrefix then
        return
    end

    default:logRobloxTelemetryCounter(
        u18,
        1,
        {metricName = a1, reason = a2}
    )
end