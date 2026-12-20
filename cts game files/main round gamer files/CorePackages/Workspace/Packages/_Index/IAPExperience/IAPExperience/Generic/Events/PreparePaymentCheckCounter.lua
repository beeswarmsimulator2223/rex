-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.Events.PreparePaymentCheckCounter
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("IAPExperience")).Parent
return {
    eventName = "PreparePaymentCheckCounter",
    throttlingPercentage = 100,
    description = "Counter on all preparePayment check",
    links = "",
    backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.Counter},
    lastUpdated = {2024, 9, 27},
}