-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.logResponseError
-- Decompile time: 1.24 ms

local Parent = (script:FindFirstAncestor("DiscoveryUtils")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local v1 = game:DefineFastInt("DiscoveryResponseErrorEventHundredthsPercent", 0)
local u16 = {eventName = "DiscoveryResponse_Error", description = "Response errors for discovery network requests"}
u16.backends = {LoggingProtocol.TelemetryBackends.Counter}
u16.throttlingPercentage = v1
u16.lastUpdated = {24, 12, 2}

local function getStatusCode(a1) -- Line: 19
    local v1 = nil

    if typeof(a1) == "table" then
        v1 = tostring(a1.StatusCode)
    end

    return v1 or "unknown"
end

return function(a1, a2, a3) -- Line: 28; upvalues: default (val), u16 (val); types: a1: string, a2: table
    if a3 == nil then
        a3 = default
    end

    assert(a3, "LoggingProtocol must exist")

    local v1 = {endpoint_name = a1}
    local v2 = nil

    if typeof(a2) == "table" then
        v2 = tostring(a2.StatusCode)
    end

    v1.status_code = v2 or "unknown"
    a3:logRobloxTelemetryCounter(u16, 1, v1)
end