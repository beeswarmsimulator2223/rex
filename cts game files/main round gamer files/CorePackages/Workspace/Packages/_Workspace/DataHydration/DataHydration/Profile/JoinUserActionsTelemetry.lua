-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Profile.JoinUserActionsTelemetry
-- Decompile time: 1.38 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local v1 = game:DefineFastInt("JoinUserActionsFetchCounterThrottleHundredthsPercent", 10000)
local u15 = {
    eventName = "joinUserActionsFetch",
    description = "JoinUserActions request outcomes; status custom field is Success or Failed.",
}
u15.backends = {LoggingProtocol.TelemetryBackends.Counter}
u15.throttlingPercentage = v1
u15.lastUpdated = {2026, 9, 30}
local u23 = {Success = true, Failed = true}

return {
    logFetchResult = function(a1) -- Line: 36; upvalues: u23 (val), LoggingProtocol (val), u15 (val); types: a1: string
        if not u23[a1] then
            return
        end

        LoggingProtocol.default:logRobloxTelemetryCounter(
            u15,
            nil,
            {status = a1}
        )
    end,
}