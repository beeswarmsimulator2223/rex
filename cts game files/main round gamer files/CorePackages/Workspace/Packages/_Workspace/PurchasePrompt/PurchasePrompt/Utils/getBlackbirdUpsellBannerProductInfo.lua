-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getBlackbirdUpsellBannerProductInfo
-- Decompile time: 3.86 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
require(Parent.RobloxSubscriptionPurchaseApp)

return function(a1) -- Line: 11
    if type(a1) == "table" and #a1 ~= 0 then
        local v1 = a1[1]
        local v2 = false

        if v1.EligibleOffers and v1.EligibleOffers[1] then
            v2 = v1.EligibleOffers[1].OfferType == "FreeTrial"
        end

        local DiscountPercent = nil
        local ProductTypeDetails = v1.ProductTypeDetails
            and v1.ProductTypeDetails.RobloxSubscriptionProductDetails
                and v1.ProductTypeDetails.RobloxSubscriptionProductDetails.FeatureConfig

        if ProductTypeDetails and ProductTypeDetails.VirtualTransactionDiscounts then
            local v3 = ProductTypeDetails.VirtualTransactionDiscounts[1]

            if v3 then
                DiscountPercent = v3.DiscountPercent
            end
        end

        return {isFreeTrial = v2, initialDiscountPercentage = DiscountPercent}
    end

    return nil
end