-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.deriveUnifiedPurchaseEventRobuxPrice
-- Decompile time: 3.08 ms

local Parent = script:FindFirstAncestor("PurchasePrompt").Parent
local deriveCartPricingView = (require(Parent.IAPExperience)).deriveCartPricingView
local FFlagPurchasePromptUnifiedEventsUseOfferAdjustedPrice = require(Parent.SharedFlags).FFlagPurchasePromptUnifiedEventsUseOfferAdjustedPrice

return function(a1, a2)
    -- Line: 21
    -- upvalues: FFlagPurchasePromptUnifiedEventsUseOfferAdjustedPrice (val), deriveCartPricingView (val)
    -- types: a2: number?
    if not FFlagPurchasePromptUnifiedEventsUseOfferAdjustedPrice then
        return a2
    end

    local v1 = deriveCartPricingView(a1)

    if v1 == nil then
        return a2
    end

    return v1.priceAfterDiscount
end