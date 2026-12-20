-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Selectors.selectIsCartPricingFetching
-- Decompile time: 1.32 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
require(PurchasePrompt.Reducers.CartPricingReducer)

return function(a1) -- Line: 15; types: a1: table
    local cartPricing = a1.cartPricing

    if cartPricing == nil then
        return false
    end

    return cartPricing.isFetching == true
end