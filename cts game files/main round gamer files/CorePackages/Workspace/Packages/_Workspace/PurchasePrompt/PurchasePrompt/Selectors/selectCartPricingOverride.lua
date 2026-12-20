-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Selectors.selectCartPricingOverride
-- Decompile time: 4.64 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local deriveCartPricingView = (require(Parent.IAPExperience)).deriveCartPricingView
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local RequestType = require(PurchasePrompt.Enums.RequestType)

local function isCartPricingKind(a1, a2)
    -- Line: 43
    -- upvalues: ProductTypeEnum (val), RequestType (val)
    -- types: a1: table?, a2: string?
    if type(a1) ~= "table" then
        if a2 ~= RequestType.GamePass and a2 ~= RequestType.Product then
            return false
        end

        return true
    end

    local kind = a1.kind

    if kind ~= ProductTypeEnum.Asset
        and kind ~= ProductTypeEnum.Bundle
        and kind ~= ProductTypeEnum.Look then
        if a2 ~= RequestType.GamePass and a2 ~= RequestType.Product then
            return false
        end

        return true
    end

    return true
end

return function(a1)
    -- Line: 56
    -- upvalues: ProductTypeEnum (val), RequestType (val), deriveCartPricingView (val)
    -- types: a1: table?
    local v1

    if a1 == nil then
        return nil
    end

    local productPayload = a1.productPayload
    local promptRequest = a1.promptRequest and a1.promptRequest.requestType

    if type(productPayload) ~= "table" then
        v1 = if promptRequest == RequestType.GamePass then
            true
        else
            not (promptRequest ~= RequestType.Product)
    else
        local kind = productPayload.kind
        v1 = if kind == ProductTypeEnum.Asset then
            true
        else
            if kind == ProductTypeEnum.Bundle then
                true
            else
                if kind ~= ProductTypeEnum.Look then
                    if promptRequest == RequestType.GamePass then
                        true
                    else
                        not (promptRequest ~= RequestType.Product)
                else
                    true
    end

    if not v1 then
        return nil
    end

    local cartPricing = a1.cartPricing

    if cartPricing == nil then
        return nil
    end

    local v2 = deriveCartPricingView(cartPricing.response)

    if v2 == nil then
        return nil
    end

    return {priceInRobux = v2.priceAfterDiscount, basePriceInRobux = v2.originalPrice}
end