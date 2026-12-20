-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchase.v4.cartPricingResponseLineItem
-- Decompile time: 6.24 ms

local IAPExperience = script:FindFirstAncestor("IAPExperience")
local decodeLuauUnicodeEscapes = require(IAPExperience.Utility.decodeLuauUnicodeEscapes)
local DiscountType = require(script.Parent.Parent.PricingTypes).DiscountType
local FFlagPurchasePromptFetchCartPricingForLooks = (require(IAPExperience.Parent.SharedFlags)).FFlagPurchasePromptFetchCartPricingForLooks
local u21 = {RobloxPlus = "ROBLOX_PLUS", MarketplaceOffer = "MARKETPLACE_OFFER", Offer = "OFFER"}

local function mapCartPricingDiscountType(a1) -- Line: 139; upvalues: DiscountType (val)
    if a1 == "ROBLOX_PLUS" then
        return DiscountType.RobloxPlusSubscription
    end

    return DiscountType.Uncategorized
end

local function isOfferDiscountType(a1) -- Line: 195
    local v1 = true

    if a1 ~= "MARKETPLACE_OFFER" then
        v1 = a1 == "OFFER"
    end

    return v1
end

return {
    getCartLineSalePriceInRobux = function(a1) -- Line: 85; types: a1: table?
        if type(a1) ~= "table" then
            return nil
        end

        local priceInRobux = a1.priceInRobux

        if type(priceInRobux) == "number" and not (priceInRobux < 0) then
            return priceInRobux
        end

        return nil
    end,
    getCartLineRegularPriceInRobux = function(a1, a2) -- Line: 96; types: a1: table?, a2: number
        if type(a1) == "table" then
            local regularPriceInRobux = a1.regularPriceInRobux

            if type(regularPriceInRobux) == "number" and a2 <= regularPriceInRobux then
                return regularPriceInRobux
            end
        end

        return a2
    end,
    extractCartPricingMarketingOffers = function(a1) -- Line: 106; upvalues: decodeLuauUnicodeEscapes (val); types: a1: table?
        local expirationTimeUtc, localizedDescription, offerId, v1
        local v2 = {}

        if type(a1) ~= "table" then
            return v2
        end

        local availableOffers = a1.availableOffers

        if type(availableOffers) ~= "table" then
            return v2
        end

        local v3 = nil
        local v4 = nil

        for i, j in availableOffers, v3, v4 do
            if type(j) == "table" then
                offerId = j.offerId
                localizedDescription = j.localizedDescription

                if type(offerId) == "string"
                    and offerId ~= ""
                    and type(localizedDescription) == "string"
                    and localizedDescription ~= "" then
                    expirationTimeUtc = j.expirationTimeUtc
                    v1 = {
                        offerId = offerId,
                        localizedDescription = decodeLuauUnicodeEscapes(localizedDescription),
                    }
                    v1.selected = j.selected == true
                    v1.expirationTimeUtc = if type(expirationTimeUtc) ~= "string" then
                        nil
                    else
                        if expirationTimeUtc == "" then nil else expirationTimeUtc

                    table.insert(v2, v1)
                end
            end
        end

        return v2
    end,
    extractDiscountRowsFromLineItems = function(a1)
        -- Line: 153
        -- upvalues: u21 (val), DiscountType (val), decodeLuauUnicodeEscapes (val)
        -- types: a1: table?
        local RobloxPlusSubscription, discountInformation, discounts, localizedDiscountAttribution,
            robuxDiscountAmount, v1, v2, v3
        local v4 = {}

        if type(a1) ~= "table" then
            return v4
        end

        local v5 = nil
        local v6 = nil

        for i, j in a1, v5, v6 do
            if type(j) == "table" then
                discountInformation = j.discountInformation

                if type(discountInformation) == "table" then
                    discounts = discountInformation.discounts

                    if type(discounts) == "table" then
                        v1 = nil
                        v2 = nil

                        for k, n in discounts, v1, v2 do
                            if type(n) == "table" then
                                robuxDiscountAmount = n.robuxDiscountAmount
                                localizedDiscountAttribution = n.localizedDiscountAttribution

                                if type(robuxDiscountAmount) == "number"
                                    and not (robuxDiscountAmount <= 0)
                                    and type(localizedDiscountAttribution) == "string"
                                    and localizedDiscountAttribution ~= "" then
                                    v3 = {percent = 0}
                                    RobloxPlusSubscription = if n.discountType ~= u21.RobloxPlus then
                                        DiscountType.Uncategorized
                                    else
                                        DiscountType.RobloxPlusSubscription
                                    v3.type = RobloxPlusSubscription
                                    v3.amountInRobux = robuxDiscountAmount
                                    v3.localizedDiscountAttribution = decodeLuauUnicodeEscapes(localizedDiscountAttribution)

                                    table.insert(v4, v3)
                                end
                            end
                        end
                    end
                end
            end
        end

        return v4
    end,
    consolidateRobloxPlusDiscounts = if not FFlagPurchasePromptFetchCartPricingForLooks then
        nil
    else
        function(a1) -- Line: 207; upvalues: DiscountType (val); types: a1: table
            local v1
            local v2 = {}
            local v3 = nil

            for i, j in a1 do
                if j.type ~= DiscountType.RobloxPlusSubscription then
                    table.insert(v2, j)
                elseif v3 ~= nil then
                    v1 = v2[v3]
                    v1.amountInRobux = v1.amountInRobux + j.amountInRobux
                else
                    table.insert(
                        v2,
                        {
                            type = j.type,
                            amountInRobux = j.amountInRobux,
                            percent = j.percent,
                            localizedDiscountAttribution = j.localizedDiscountAttribution,
                        }
                    )

                    v3 = #v2
                end
            end

            return v2
        end,
    computePriceWithoutOffersDiscounts = function(a1, a2) -- Line: 237; upvalues: u21 (val); types: a1: table?, a2: number
        local discountInformation, discountType, discounts, robuxDiscountAmount, v1, v2, v3
        local v4 = a2

        if type(a1) ~= "table" then
            return v4
        end

        local v5 = nil
        local v6 = nil

        for i, j in a1, v5, v6 do
            if type(j) == "table" then
                discountInformation = j.discountInformation

                if type(discountInformation) == "table" then
                    discounts = discountInformation.discounts

                    if type(discounts) == "table" then
                        v1 = nil
                        v2 = nil

                        for k, n in discounts, v1, v2 do
                            if type(n) == "table" then
                                discountType = n.discountType
                                v3 = true

                                if discountType ~= u21.MarketplaceOffer then
                                    v3 = discountType == u21.Offer
                                end

                                if v3 then
                                    robuxDiscountAmount = n.robuxDiscountAmount

                                    if type(robuxDiscountAmount) == "number" and robuxDiscountAmount > 0 then
                                        v4 = v4 + robuxDiscountAmount
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        return v4
    end,
    extractCartPricingSavingsSummary = function(a1) -- Line: 270; upvalues: decodeLuauUnicodeEscapes (val); types: a1: table?
        if type(a1) ~= "table" then
            return nil
        end

        local savingsSummary = a1.savingsSummary

        if type(savingsSummary) == "string" and savingsSummary ~= "" then
            return decodeLuauUnicodeEscapes(savingsSummary)
        end

        return nil
    end,
}