-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.BuyRobuxRouting.BuyRobuxRouting.logBuyRobuxRoutingCallsite
-- Decompile time: 1.03 ms

local Parent = (script:FindFirstAncestor("BuyRobuxRouting")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local u9 = {
    eventName = "BuyRobuxNewRoutingCallsite",
    throttlingPercentage = 10000,
    description = "Fires when a new Buy Robux routing callsite runs.",
}
u9.backends = {LoggingProtocol.TelemetryBackends.Counter}
u9.lastUpdated = {2026, 10, 21}

return function(a1) -- Line: 14; upvalues: LoggingProtocol (val), u9 (val); types: a1: string
    LoggingProtocol.default:logRobloxTelemetryCounter(
        u9,
        1,
        {callsite = a1}
    )
end