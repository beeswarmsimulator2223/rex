-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Hooks.useDiscountSummaryProps
-- Decompile time: 2.10 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local DiscountType = (require(Parent.IAPExperience)).DiscountType

require(BulkPurchaseApp.Store.Types)

local FFlagAXAddOffersToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: React (val), DiscountType (val), FFlagAXAddOffersToBulkPurchase (val)
    -- types: a2: number, a3: string?
    return React.useMemo(
        function()
            -- Line: 21
            -- upvalues: a1 (val), DiscountType (upval), a2 (val), FFlagAXAddOffersToBulkPurchase (upval), a3 (val)
            local Uncategorized, v1

            if not a1 then
                return nil
            end

            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1.discounts, v3, v4 do
                v1 = {}
                Uncategorized = DiscountType[j.discountCampaign] or DiscountType.Uncategorized
                v1.type = Uncategorized
                v1.amountInRobux = j.robuxDiscountAmount or 0
                v1.percent = j.robuxDiscountPercentage or 0
                v1.localizedDiscountAttribution = j.localizedDiscountAttribution

                table.insert(v2, v1)
            end

            return {
                itemPrice = {basePriceInRobux = a1.originalPrice, priceInRobux = a2, discounts = v2},
                savingsSummary = if not FFlagAXAddOffersToBulkPurchase then nil else a3,
            }
        end,
        {a1, a2, a3}
    )
end