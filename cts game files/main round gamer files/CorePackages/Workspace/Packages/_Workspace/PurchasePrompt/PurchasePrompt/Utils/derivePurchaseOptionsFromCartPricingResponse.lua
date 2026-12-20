-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.derivePurchaseOptionsFromCartPricingResponse
-- Decompile time: 9.81 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent

require(Parent.IAPExperience)
require(PurchasePrompt.types)

local deriveSelectedOfferIdsFromCartPricing = require(script.Parent.deriveSelectedOfferIdsFromCartPricing)

return function(a1) -- Line: 17; upvalues: deriveSelectedOfferIdsFromCartPricing (val)
    if a1 == nil then
        return nil
    end

    local v1 = deriveSelectedOfferIdsFromCartPricing(a1)

    if #v1 == 0 then
        return nil
    end

    local v2 = {}

    for i, j in v1 do
        table.insert(
            v2,
            {Id = j}
        )
    end

    return {Offers = v2}
end