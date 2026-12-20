-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v4.aggregateCartPricingForMultiItem
-- Decompile time: 1.16 ms

local cartPricingResponseLineItem = require(script.Parent.cartPricingResponseLineItem)
return function(a1) -- Line: 20; upvalues: cartPricingResponseLineItem (val)
    if type(a1) ~= "table" then
        return nil
    end

    local errors = a1.errors

    if type(errors) == "table" and next(errors) ~= nil then
        return nil
    end

    local items = a1.items

    if type(items) == "table" and next(items) ~= nil then
        local v1
        local v2 = 0
        local v3 = 0

        for i, v in ipairs(items) do
            v1 = cartPricingResponseLineItem.getCartLineSalePriceInRobux(v)

            if v1 == nil then
                return nil
            end

            v2 = v2 + cartPricingResponseLineItem.getCartLineRegularPriceInRobux(v, v1)
            v3 = v3 + v1
        end

        local v4 = v2 - v3

        if v4 <= 0 then
            return nil
        end

        return {subtotalRobux = v2, totalRobux = v3, savingsRobux = v4, itemCount = #items}
    end

    return nil
end