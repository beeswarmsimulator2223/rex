-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.BuyRobuxRouting.BuyRobuxRouting.EngineFeatures
-- Decompile time: 0.34 ms

return {
    isRobloxSubscriptionReadSupported = function() -- Line: 5
        return game:GetEngineFeature("ReadHasRobloxSubscriptionLua")
    end,
    isFirstTimePurchaseConsentStorageSupported = function() -- Line: 9
        return game:GetEngineFeature("FirstTimePurchaseConsentAcknowledgedStorageKey")
    end,
}