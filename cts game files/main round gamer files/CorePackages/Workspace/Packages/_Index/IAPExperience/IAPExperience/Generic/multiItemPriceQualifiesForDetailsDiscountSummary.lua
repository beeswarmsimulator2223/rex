-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.multiItemPriceQualifiesForDetailsDiscountSummary
-- Decompile time: 0.69 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local DiscountType = require(IAPExperience.ProductPurchase.PricingTypes).DiscountType

return function(a1) -- Line: 12; upvalues: DiscountType (val)
    if not a1 then
        return false
    end

    if #a1.discounts >= 2 then
        return true
    end

    for i, j in a1.discounts do
        if j.type ~= DiscountType.BlackbirdSubscription
            and j.type ~= DiscountType.RobloxPlusSubscription then
            continue
        end

        return true
    end

    return false
end