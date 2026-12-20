-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.resolveRefreshedProductInfo
-- Decompile time: 6.09 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local mapCatalogDiscountInfoToPriceDiscountDetails = require(PurchasePrompt.Utils.mapCatalogDiscountInfoToPriceDiscountDetails)

return function(a1, a2, a3, a4)
    -- Line: 11
    -- upvalues: mapCatalogDiscountInfoToPriceDiscountDetails (val)
    -- types: a3: string?, a4: number?
    if a3 and a3 ~= "" then
        local price = nil

        if a2 ~= nil and a2.data ~= nil then
            for i, v in ipairs(a2.data) do
                if v.collectibleItemInstanceId == a3 then
                    price = v.price
                    break
                end
            end
        end

        if price == nil and a1 ~= nil then
            price = a1.lowestResalePrice
        end

        if price then
            return {refreshedExpectedPrice = price, PriceInRobux = price}
        end

        return nil
    end

    if a4 and a4 ~= 0 then
        if a1 ~= nil and a1.timedOptions then
            local price_2

            for i2, i3 in ipairs(a1.timedOptions) do
                if i3.days == a4 then
                    price_2 = i3.price

                    if i3.discountInformation and i3.discountInformation.originalPrice then
                        price_2 = i3.discountInformation.originalPrice
                    end

                    return {
                        refreshedExpectedPrice = i3.price,
                        PriceInRobux = i3.price,
                        UserBasePriceInRobux = price_2,
                        PriceDiscountDetails = mapCatalogDiscountInfoToPriceDiscountDetails(i3.discountInformation),
                    }
                end
            end
        end

        return nil
    end

    if a1 ~= nil then
        return {refreshedExpectedPrice = a1.price}
    end

    return nil
end