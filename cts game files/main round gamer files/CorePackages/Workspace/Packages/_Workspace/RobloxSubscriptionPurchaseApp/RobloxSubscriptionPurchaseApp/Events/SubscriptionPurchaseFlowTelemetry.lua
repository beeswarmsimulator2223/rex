-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Events.SubscriptionPurchaseFlowTelemetry
-- Decompile time: 8.49 ms

local Parent = (script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")).Parent
return {
    SubscriptionPurchaseFlowEvent = {
        eventName = "SubscriptionPurchaseFlow",
        description = "Subscription purchase funnel (upsell, modal, purchase outcomes); correlates via client_session_id_type + client_session_id.",
        backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.EventIngest},
        throttlingPercentage = game:DefineFastInt("SubscriptionPurchaseFlowEventIngestThrottleHundredthsPercent", 0),
        lastUpdated = {2026, 4, 2},
    },
}