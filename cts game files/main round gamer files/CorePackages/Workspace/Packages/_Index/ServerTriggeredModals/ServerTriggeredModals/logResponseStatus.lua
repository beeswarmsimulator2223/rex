-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.logResponseStatus
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("ServerTriggeredModals")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local u10 = {
    eventName = "ServerTriggeredModals_HttpStatusCode",
    description = "Response status code from server triggered modals request",
}
u10.backends = {LoggingProtocol.TelemetryBackends.Counter}
u10.lastUpdated = {25, 8, 29}

return function(a1, a2, a3) -- Line: 18; upvalues: default (val), u10 (val); types: a1: string, a2: number?
    if a3 == nil then
        a3 = default
    end

    assert(a3, "loggingProtocol must exists")

    a3:logRobloxTelemetryCounter(
        u10,
        1,
        {endpoint_name = a1, status_code = a2 or "unknown"}
    )
end