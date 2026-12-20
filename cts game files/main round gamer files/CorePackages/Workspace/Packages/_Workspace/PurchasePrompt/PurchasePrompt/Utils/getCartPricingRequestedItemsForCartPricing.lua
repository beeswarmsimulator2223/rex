-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getCartPricingRequestedItemsForCartPricing
-- Decompile time: 11.51 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum

local function buildPermanentRowsFromIds(a1) -- Line: 27; types: a1: table
    local v1 = table.create(#a1)

    for i, j in a1 do
        if type(j) == "string" and j ~= "" then
            table.insert(
                v1,
                {isPermanent = true, collectibleItemId = j}
            )
        end
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 37
    -- upvalues: ProductTypeEnum (val), buildPermanentRowsFromIds (val)
    -- types: a1: string?
    if type(a2) == "table" and a2.kind == ProductTypeEnum.Look then
        local cartPricingRequestedItems = a2.cartPricingRequestedItems

        if type(cartPricingRequestedItems) == "table" and #cartPricingRequestedItems > 0 then
            local rentalDays, v1
            local v2 = table.create(#cartPricingRequestedItems)
            local v3 = nil
            local v4 = nil

            for i, j in cartPricingRequestedItems, v3, v4 do
                rentalDays = j.rentalDays
                v1 = false

                if type(rentalDays) == "number" then
                    v1 = rentalDays > 0
                end

                table.insert(
                    v2,
                    {
                        collectibleItemId = j.collectibleItemId,
                        rentalDays = if not v1 then nil else rentalDays,
                        isPermanent = if not v1 then true else nil,
                    }
                )
            end

            return v2
        end

        local collectibleItemIds = if type(a3) ~= "table" then nil else a3.collectibleItemIds

        if type(collectibleItemIds) == "table" and #collectibleItemIds > 0 then
            local v5 = buildPermanentRowsFromIds(collectibleItemIds)

            if #v5 > 0 then
                return v5
            end
        end

        return nil
    end

    if a1 ~= nil and a1 ~= "" then
        local v6 = {collectibleItemId = a1}

        if type(a2) == "table" and a2.kind == ProductTypeEnum.Asset then
            local timedOptionDays = a2.timedOptionDays

            if type(timedOptionDays) == "number" and timedOptionDays > 0 then
                v6.rentalDays = timedOptionDays
            end
        end

        if v6.rentalDays == nil then
            v6.isPermanent = true
        end

        return {v6}
    end

    return nil
end