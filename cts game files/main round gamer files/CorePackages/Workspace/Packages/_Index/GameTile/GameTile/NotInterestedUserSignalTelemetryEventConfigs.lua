-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.NotInterestedUserSignalTelemetryEventConfigs
-- Decompile time: 0.87 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)

return {
    NotInterestedMissingAppPage = {
        eventName = "Discovery_NotInterestedMissingAppPage",
        description = "Counter for Not Interested Missing App Page",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {25, 8, 14},
    },
    NotInterestedUserSignalFailed = {
        eventName = "Discovery_NotInterestedUserSignalFailed",
        description = "Counter for Not Interested User Signal Failed",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {25, 8, 14},
    },
}