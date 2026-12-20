-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Internal.logCounter
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("InExperienceOffers")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

return function(a1, a2, a3) -- Line: 11; upvalues: LoggingProtocol (val); types: a2: number?, a3: table?
    LoggingProtocol.default:logRobloxTelemetryCounter(
        a1,
        a2 or 1,
        a3 or {}
    )
end