-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Selectors.selectCartPricingResponse
-- Decompile time: 2.27 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
require(Parent.IAPExperience)

return function(a1) -- Line: 22; types: a1: table
    local cartPricing = a1.cartPricing

    if cartPricing == nil then
        return nil
    end

    return cartPricing.response
end