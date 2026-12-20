-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Selectors.selectProductPrice
-- Decompile time: 1.81 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local getPlayerPrice = require(PurchasePrompt.Utils.getPlayerPrice)
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = require(Parent.SharedFlags).FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local selectCartPricingOverride = require(script.Parent.selectCartPricingOverride)

return function(a1)
    -- Line: 8
    -- upvalues: getPlayerPrice (val), FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (val)
    -- upvalues: selectCartPricingOverride (val)
    local collectibleItemInstanceId = a1.promptRequest.collectibleItemInstanceId
    local expectedPrice = a1.promptRequest.expectedPrice
    local priceInRobux = getPlayerPrice(a1.productInfo, a1.accountInfo.membershipType == 4)

    if not collectibleItemInstanceId then
        if FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
            and a1.productPayload
            and a1.productPayload.timedOptionDays ~= nil then
            priceInRobux = expectedPrice
        end
    elseif collectibleItemInstanceId ~= ""
        or FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
            and a1.productPayload and a1.productPayload.timedOptionDays ~= nil then
        priceInRobux = expectedPrice
    end

    local v1 = selectCartPricingOverride(a1)

    if v1 ~= nil then
        priceInRobux = v1.priceInRobux
    end

    return priceInRobux
end