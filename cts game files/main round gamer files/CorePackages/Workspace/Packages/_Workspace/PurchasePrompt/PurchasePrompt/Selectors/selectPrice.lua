-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Selectors.selectPrice
-- Decompile time: 2.56 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent

require(Parent.IAPExperience)

local FFlagFixResaleDisplayPrice = require(PurchasePrompt.Flags.FFlagFixResaleDisplayPrice)
local selectCartPricingOverride = require(script.Parent.selectCartPricingOverride)

return function(a1)
    -- Line: 30
    -- upvalues: FFlagFixResaleDisplayPrice (val), selectCartPricingOverride (val)
    -- types: a1: table
    local productInfo = a1.productInfo
    local priceInRobux = productInfo.price or 0
    local basePriceInRobux = productInfo.basePrice or priceInRobux
    local priceDiscountDetails = productInfo.priceDiscountDetails or {}

    if FFlagFixResaleDisplayPrice and a1.promptRequest then
        local collectibleItemInstanceId = a1.promptRequest.collectibleItemInstanceId

        if collectibleItemInstanceId and collectibleItemInstanceId ~= "" then
            local expectedPrice = a1.promptRequest.expectedPrice

            if expectedPrice ~= nil then
                priceInRobux = expectedPrice
                basePriceInRobux = expectedPrice
            end
        end
    end

    local v1 = selectCartPricingOverride(a1)

    if v1 ~= nil then
        priceInRobux = v1.priceInRobux

        if v1.basePriceInRobux ~= nil then
            basePriceInRobux = v1.basePriceInRobux
        end
    end

    return {
        priceInRobux = priceInRobux,
        basePriceInRobux = basePriceInRobux,
        discounts = priceDiscountDetails,
        savingsSummaryOverride = productInfo.savingsSummaryOverride,
    }
end