-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Events.VirtualItemBadgeCounter
-- Decompile time: 0.42 ms

local Parent = (script:FindFirstAncestor("IAPExperience")).Parent
return {
    VirtualItemBadgeShownCounter = {
        eventName = "VirtualItemBadgeShownCounter",
        throttlingPercentage = 100,
        description = "Counter on all virtual item badge shown",
        links = "",
        backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.Counter},
        lastUpdated = {2025, 5, 15},
    },
}