-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Events.ProductPurchasePromptCounter
-- Decompile time: 0.45 ms

local Parent = (script:FindFirstAncestor("IAPExperience")).Parent
return {
    ProductPurchasePromptCounter = {
        eventName = "ProductPurchaseErrorPromptShownCounter",
        throttlingPercentage = 100,
        description = "Counter on all product purchase error prompt shown",
        links = "",
        backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.Counter},
        lastUpdated = {2025, 8, 26},
    },
}