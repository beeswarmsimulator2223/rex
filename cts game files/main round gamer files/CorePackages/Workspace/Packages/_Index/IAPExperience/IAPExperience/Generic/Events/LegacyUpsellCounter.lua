-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Events.LegacyUpsellCounter
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("IAPExperience")).Parent
return {
    LegacyUpsellShownCounter = {
        eventName = "LegacyUpsellShownCounter",
        throttlingPercentage = 100,
        description = "Counter on all legacy upsell shown",
        links = "",
        backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.Counter},
        lastUpdated = {2025, 7, 15},
    },
}