-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Internal.logCounter
-- Decompile time: 1.52 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

return function(a1, a2) -- Line: 18; upvalues: LoggingProtocol (val); types: a2: number?
    LoggingProtocol.default:logRobloxTelemetryCounter(
        a1,
        a2 or 1,
        {}
    )
end