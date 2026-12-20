-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.applyCartPricingOffersToLineItems
-- Decompile time: 10.09 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent

require(Parent.IAPExperience)
require(PurchasePrompt.types)

return function(a1, a2, a3) -- Line: 18; types: a1: table, a3: table
    local discountId, discountInformation, v1, v2
    local v3 = {}

    for i, j in a3 do
        v3[j] = true
    end

    local v4 = {}
    local v5 = a2.items or {}
    local v6 = nil
    local v7 = nil

    for k, n in v5, v6, v7 do
        discountInformation = n.discountInformation
        v1 = {}

        for m, i5 in discountInformation and discountInformation.discounts or {} do
            discountId = i5.discountId

            if discountId ~= nil and v3[discountId] then
                table.insert(v1, discountId)
            end
        end

        if #v1 > 0 then
            v4[n.collectibleItemId] = {offerIds = v1, priceInRobux = n.priceInRobux}
        end
    end

    v5 = {}
    v7 = nil
    local v8 = nil

    for i6, i7 in a1, v7, v8 do
        v1 = v4[i7.collectibleItemId]

        if v1 == nil then
            table.insert(v5, i7)
        else
            v2 = table.clone(i7)
            v2.offerIds = v1.offerIds

            if v1.priceInRobux ~= nil then
                v2.agreedPriceRobux = v1.priceInRobux
            end

            table.insert(v5, v2)
        end
    end

    return v5
end