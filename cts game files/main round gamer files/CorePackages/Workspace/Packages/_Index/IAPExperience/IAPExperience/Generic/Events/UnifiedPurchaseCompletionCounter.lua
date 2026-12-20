-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Events.UnifiedPurchaseCompletionCounter
-- Decompile time: 0.44 ms

local Parent = (script:FindFirstAncestor("IAPExperience")).Parent
return {
    UnifiedProductPurchaseCompletionModalShownCounter = {
        eventName = "UnifiedProductPurchaseCompletionModalShownCounter",
        throttlingPercentage = 100,
        description = "Counter fired when Unified Purchase Completion Modal is shown.",
        backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.Counter},
        lastUpdated = {2025, 10, 8},
    },
}