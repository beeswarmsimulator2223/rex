-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Events.VIPServerPostPurchaseTelemetry
-- Decompile time: 1.56 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local v1 = game:DefineFastInt("VIPServerPostPurchaseTelemetryThrottleHundredthsPercent", 10000)

return {
    PrivateServerConfigEvent = {
        eventName = "privateServerConfig",
        description = "Impressions and clicks on the in-experience private server setup and join screens.",
        backends = {LoggingProtocol.TelemetryBackends.EventIngest},
        lastUpdated = {2026, 11, 6},
        throttlingPercentage = v1,
    },
    VIPServerTeleportFailedCounter = {
        eventName = "VIPServerPostPurchaseTeleportFailedCounter",
        description = "Counter fired when teleporting the buyer into their new private server fails.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2026, 11, 6},
        throttlingPercentage = v1,
    },
}