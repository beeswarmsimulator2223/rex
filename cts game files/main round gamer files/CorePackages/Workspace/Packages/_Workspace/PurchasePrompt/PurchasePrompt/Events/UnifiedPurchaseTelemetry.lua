-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Events.UnifiedPurchaseTelemetry
-- Decompile time: 2.88 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local v1 = game:DefineFastInt("UnifiedPurchaseTelemetryEventIngestThrottleHundredthsPercent", 100)

return {
    UnifiedProductPurchaseModalShownCounter = {
        eventName = "UnifiedProductPurchaseModalShownCounter",
        description = "Counter fired when Unified Purchase Modal is shown.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2025, 9, 22},
        throttlingPercentage = v1,
    },
    UnifiedProductPurchaseModalBuyItemButtonClickedCounter = {
        eventName = "UnifiedProductPurchaseModalBuyItemButtonClickedCounter",
        description = "Counter fired when Unified Purchase Modal buy item button is clicked.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2025, 9, 22},
        throttlingPercentage = v1,
    },
    UnifiedProductPurchaseModalCancelButtonClickedCounter = {
        eventName = "UnifiedProductPurchaseModalCancelButtonClickedCounter",
        description = "Counter fired when Unified Purchase Modal cancel button is clicked.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2025, 9, 22},
        throttlingPercentage = v1,
    },
    UnifiedProductPurchaseModalPurchaseAttemptedCounter = {
        eventName = "UnifiedProductPurchaseModalPurchaseAttemptedCounter",
        description = "Counter fired when Unified Purchase Modal purchase attempt is made.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2025, 9, 22},
        throttlingPercentage = v1,
    },
    UnifiedProductPurchaseModalPurchaseSuccessCounter = {
        eventName = "UnifiedProductPurchaseModalPurchaseSuccessCounter",
        description = "Counter fired when Unified Purchase Modal purchase success occurs.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2025, 9, 22},
        throttlingPercentage = v1,
    },
    UnifiedProductPurchaseCompletionModalShownCounter = {
        eventName = "UnifiedProductPurchaseCompletionModalShownCounter",
        description = "Counter fired when Unified Purchase Modal purchase success occurs.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2025, 9, 22},
        throttlingPercentage = v1,
    },
    UnifiedRobuxUpsellModalShownCounter = {
        eventName = "UnifiedRobuxUpsellModalShownCounter",
        description = "Counter fired when Unified Robux Upsell Modal is shown.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2025, 10, 4},
        throttlingPercentage = v1,
    },
    UnifiedRobuxUpsellModalBuyButtonClickedCounter = {
        eventName = "UnifiedRobuxUpsellModalBuyButtonClickedCounter",
        description = "Counter fired when Unified Robux Upsell Modal buy button is clicked.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2025, 10, 4},
        throttlingPercentage = v1,
    },
    UnifiedRobuxUpsellRobuxPurchaseCompletedCounter = {
        eventName = "UnifiedRobuxUpsellRobuxPurchaseCompletedCounter",
        description = "Counter fired when Robux was successfully purchased during the Unified Robux Upsell Flow.  Doesn't include successful item purchase after upsell.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2026, 2, 9},
        throttlingPercentage = v1,
    },
    UnifiedRobuxUpsellRobuxPurchaseFailedCounter = {
        eventName = "UnifiedRobuxUpsellRobuxPurchaseFailedCounter",
        description = "Counter fired when Robux upsell flow failed during balance polling retries in the Unified Robux Upsell Flow.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2026, 2, 9},
        throttlingPercentage = v1,
    },
    UnifiedCartPricingFetchSucceededCounter = {
        eventName = "UnifiedCartPricingFetchSucceededCounter",
        description = "Counter fired when the cart-pricing fetch resolves.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2026, 6, 2},
        throttlingPercentage = v1,
    },
    UnifiedCartPricingFetchFailedCounter = {
        eventName = "UnifiedCartPricingFetchFailedCounter",
        description = "Counter fired when the cart-pricing fetch rejects.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2026, 6, 2},
        throttlingPercentage = v1,
    },
    UnifiedCartPricingHandlerErrorCounter = {
        eventName = "UnifiedCartPricingHandlerErrorCounter",
        description = "Counter fired when the container's cart-pricing success handler throws.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2026, 6, 2},
        throttlingPercentage = v1,
    },
    UnifiedCartPricingBuyBlockedWhileFetchingCounter = {
        eventName = "UnifiedCartPricingBuyBlockedWhileFetchingCounter",
        description = "Counter fired when a purchase is blocked because a cart-pricing fetch is in flight.",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2026, 6, 11},
        throttlingPercentage = v1,
    },
    UnifiedProductPurchaseFlowEvent = {
        eventName = "UnifiedProductPurchaseFlow",
        description = "Data points on all Unified Product Purchase Flow events.",
        backends = {LoggingProtocol.TelemetryBackends.EventIngest},
        throttlingPercentage = game:DefineFastInt("EnableUnifiedProductPurchaseFlowThrottleHundredthsPercent", 0),
        lastUpdated = {2025, 10, 4},
    },
}