-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.BuyRobuxRouting.BuyRobuxRouting.logBuyRobuxRoutingDecision
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("BuyRobuxRouting")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local u9 = {
    eventName = "BuyRobuxRoutingDecision",
    throttlingPercentage = 10000,
    description = "Fires when new Buy Robux routing chooses a destination.",
}
u9.backends = {LoggingProtocol.TelemetryBackends.Counter}
u9.lastUpdated = {2026, 10, 21}

return function(a1, a2) -- Line: 17; upvalues: LoggingProtocol (val), u9 (val); types: a1: string, a2: string
    LoggingProtocol.default:logRobloxTelemetryCounter(
        u9,
        1,
        {destination = a1, reason = a2}
    )
end