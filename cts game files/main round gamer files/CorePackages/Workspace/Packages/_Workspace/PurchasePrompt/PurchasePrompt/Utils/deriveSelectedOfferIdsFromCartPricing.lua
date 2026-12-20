-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.deriveSelectedOfferIdsFromCartPricing
-- Decompile time: 1.24 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local deriveCartPricingView = require(Parent.IAPExperience).deriveCartPricingView

return function(a1) -- Line: 14; upvalues: deriveCartPricingView (val)
    local v1 = deriveCartPricingView(a1)

    if v1 == nil then
        return {}
    end

    return v1.selectedOfferIds
end