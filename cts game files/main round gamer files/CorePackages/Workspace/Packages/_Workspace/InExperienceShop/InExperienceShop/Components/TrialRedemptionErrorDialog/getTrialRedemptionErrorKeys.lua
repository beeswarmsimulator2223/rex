-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.TrialRedemptionErrorDialog.getTrialRedemptionErrorKeys
-- Decompile time: 0.84 ms

local u0 = {
    title = "Feature.InExperienceShop.GenericTransactionErrorTitle",
    body = "Feature.InExperienceShop.GenericTransactionErrorBody",
}
local u1 = {
    ActiveFreeTrialExists = {
        title = "Feature.InExperienceShop.Description.ActiveFreeTrialExistsTitle",
        body = "Feature.InExperienceShop.Description.ActiveFreeTrialExistsBody",
    },
    GamePassAlreadyOwned = {
        title = "Feature.InExperienceShop.Description.GamePassAlreadyOwnedTitle",
        body = "Feature.InExperienceShop.Description.GamePassAlreadyOwnedBody",
    },
    FreeTrialAlreadyRedeemed = {
        title = "Feature.InExperienceShop.Description.FreeTrialAlreadyRedeemedTitle",
        body = "Feature.InExperienceShop.Description.FreeTrialAlreadyRedeemedBody",
    },
    GamePassTrialNotEnabled = {
        title = "Feature.InExperienceShop.Description.GamePassTrialNotEnabledTitle",
        body = "Feature.InExperienceShop.Description.GamePassTrialNotEnabledBody",
    },
    GamePassNotPurchasable = {
        title = "Feature.InExperienceShop.Description.GamePassNotPurchasableTitle",
        body = "Feature.InExperienceShop.Description.GamePassNotPurchasableBody",
    },
    GamePassNotInUniverse = {
        title = "Feature.InExperienceShop.Description.GamePassNotInUniverseTitle",
        body = "Feature.InExperienceShop.Description.GamePassNotInUniverseBody",
    },
}

return function(a1) -- Line: 41; upvalues: u0 (val), u1 (val); types: a1: string?
    if a1 == nil then
        return u0
    end

    return u1[a1] or u0
end