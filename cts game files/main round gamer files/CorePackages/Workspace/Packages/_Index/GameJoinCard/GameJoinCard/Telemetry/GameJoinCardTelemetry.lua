-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Telemetry.GameJoinCardTelemetry
-- Decompile time: 1.78 ms

local Parent = (script:FindFirstAncestor("GameJoinCard")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local v1 = game:DefineFastInt("MobileGameJoinCardBannerLoadCounterThrottleHundredthsPercent", 10000)
local u15 = {
    eventName = "mobileGameJoinCardBannerLoad",
    description = "MobileGameJoinCard banner image resolution outcomes; status custom field is one of Success / NotFound / Fallback / Failed.",
}
u15.backends = {LoggingProtocol.TelemetryBackends.Counter}
u15.throttlingPercentage = v1
u15.lastUpdated = {2026, 5, 14}
local u23 = {Success = true, NotFound = true, Fallback = true, Failed = true}
local v2 = game:DefineFastInt("GameJoinCardActionsResolveStatThrottleHundredthsPercent", 10000)
local u31 = {
    eventName = "gameJoinCardActionsResolve",
    links = "",
    description = "Milliseconds a visible join card waited on JoinUserActions. status is Ready or Failed. surface is mobile or desktop.",
}
u31.backends = {LoggingProtocol.TelemetryBackends.Stats}
u31.throttlingPercentage = v2
u31.lastUpdated = {2026, 10, 5}
local u39 = {Ready = true, Failed = true}

return {
    logBannerLoadResult = function(a1) -- Line: 49; upvalues: u23 (val), LoggingProtocol (val), u15 (val); types: a1: string
        if not u23[a1] then
            return
        end

        LoggingProtocol.default:logRobloxTelemetryCounter(
            u15,
            nil,
            {status = a1}
        )
    end,
    logActionsResolved = function(a1, a2, a3)
        -- Line: 76
        -- upvalues: u39 (val), LoggingProtocol (val), u31 (val)
        -- types: a1: number, a2: string, a3: string
        if not u39[a2] then
            return
        end

        LoggingProtocol.default:logRobloxTelemetryStat(
            u31,
            math.max(0, (math.floor(a1))),
            {status = a2, surface = a3}
        )
    end,
}