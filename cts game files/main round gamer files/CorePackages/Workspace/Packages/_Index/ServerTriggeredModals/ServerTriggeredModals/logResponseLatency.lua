-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.logResponseLatency
-- Decompile time: 0.76 ms

local Parent = (script:FindFirstAncestor("ServerTriggeredModals")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local u10 = {
    eventName = "ServerTriggeredModals_NetworkLatency",
    description = "Response latency from server triggered modals request",
}
u10.backends = {LoggingProtocol.TelemetryBackends.Stats}
u10.lastUpdated = {25, 8, 29}

return function(a1, a2, a3, a4)
    -- Line: 18
    -- upvalues: default (val), u10 (val)
    -- types: a1: string, a2: number, a3: number?
    if a4 == nil then
        a4 = default
    end

    assert(a4, "loggingProtocol must exists")

    a4:logRobloxTelemetryStat(
        u10,
        a2,
        {endpoint_name = a1, status_code = a3}
    )
end