-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Stores.GetInspectAvatarTooltipStore.InspectAvatarTooltipImpressionCache
-- Decompile time: 0.98 ms

return (require((script:FindFirstAncestor("ProfilePlatform")).Parent.SocialCommon)).Utils.ImpressionCacheImpl({
    appStorageKey = "ProfileInspectAndBuyImpressionCount",
    dismissedValue = -1,
    isKeyAvailableInEngine = game:GetEngineFeature("ProfileInspectAndBuyImpressionCountStorageKey"),
})