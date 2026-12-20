-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Utils.logCounter
-- Decompile time: 0.52 ms

local Parent = (script:FindFirstAncestor("ExperienceStoreServerDrivenUi")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

return function(a1, a2, a3) -- Line: 8; upvalues: LoggingProtocol (val); types: a2: number?, a3: table?
    LoggingProtocol.default:logRobloxTelemetryCounter(
        a1,
        a2 or 1,
        a3 or {}
    )
end