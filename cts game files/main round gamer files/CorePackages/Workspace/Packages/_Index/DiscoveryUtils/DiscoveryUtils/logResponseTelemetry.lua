-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.logResponseTelemetry
-- Decompile time: 1.48 ms

local Parent = (script:FindFirstAncestor("DiscoveryUtils")).Parent
local default = require(Parent.LoggingProtocol).default
local v1 = game:DefineFastInt("DiscoveryResponseSizeEventHundredthsPercent", 0)
local u16 = {
    eventName = "DiscoveryResponseSize",
    description = "Response body size for discovery network requests",
    links = "",
}
u16.backends = {default.TelemetryBackends.Stats}
u16.throttlingPercentage = v1
u16.lastUpdated = {24, 8, 2}

return function(a1, a2, a3) -- Line: 23; upvalues: default (val), u16 (val); types: a1: string, a2: table
    if a3 == nil then
        a3 = default
    end

    assert(a3, "LoggingProtocol must exist")

    a3:logRobloxTelemetryStat(
        u16,
        a2.responseSize,
        {endpoint_name = a1}
    )
end