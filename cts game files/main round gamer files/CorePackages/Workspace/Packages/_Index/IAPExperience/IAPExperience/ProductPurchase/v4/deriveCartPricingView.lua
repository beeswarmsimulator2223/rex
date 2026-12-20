-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v4.deriveCartPricingView
-- Decompile time: 2.85 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local cartPricingResponseLineItem = require(script.Parent.cartPricingResponseLineItem)
local FFlagPurchasePromptFetchCartPricingForLooks = (require(IAPExperience.Parent.SharedFlags)).FFlagPurchasePromptFetchCartPricingForLooks
local u20 = game:DefineFastFlag("AXAllowFreeItemsFromOffer", false)

require(script.Parent.Parent.PricingTypes)

return function(a1)
    -- Line: 45
    -- upvalues: cartPricingResponseLineItem (val), u20 (val), FFlagPurchasePromptFetchCartPricingForLooks (val)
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

        for i, j in items do
            v1 = cartPricingResponseLineItem.getCartLineSalePriceInRobux(j)

            if v1 == nil then
                return nil
            end

            v2 = v2 + v1
            v3 = v3 + cartPricingResponseLineItem.getCartLineRegularPriceInRobux(j, v1)
        end

        if not u20 and v2 <= 0 then
            return nil
        end

        if u20 and v2 < 0 then
            return nil
        end

        local v4 = cartPricingResponseLineItem.extractCartPricingMarketingOffers(a1)
        local v5 = {}

        for k, n in v4 do
            if n.selected then
                table.insert(v5, n.offerId)
            end
        end

        local v6 = nil

        if FFlagPurchasePromptFetchCartPricingForLooks then
            v6 = cartPricingResponseLineItem.consolidateRobloxPlusDiscounts((cartPricingResponseLineItem.extractDiscountRowsFromLineItems(items)))
        end

        return {
            priceAfterDiscount = v2,
            originalPrice = v3,
            priceWithoutOffersDiscounts = cartPricingResponseLineItem.computePriceWithoutOffersDiscounts(items, v2),
            hasSavings = v2 < v3,
            itemCount = #items,
            discounts = if not FFlagPurchasePromptFetchCartPricingForLooks then
                cartPricingResponseLineItem.extractDiscountRowsFromLineItems(items)
            else
                v6,
            offers = v4,
            selectedOfferIds = v5,
            savingsSummary = cartPricingResponseLineItem.extractCartPricingSavingsSummary(a1),
        }
    end

    return nil
end