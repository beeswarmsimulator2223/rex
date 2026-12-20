-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Mocks.MockPostInGameItemCartPricing
-- Decompile time: 5.78 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Promise = require(Parent_2.Promise)

require(Parent_2.types)
require(Parent.IAPExperience)
require(Parent.PurchasePromptLite)

local function isOfferDeselected(a1) -- Line: 22; types: a1: table?
    if a1 == nil then
        return false
    end

    for i, j in a1 do
        if j == "be86b44b-462a-41a2-a059-01411756f07d" then
            return true
        end
    end

    return false
end

local function buildMockResponse(a1) -- Line: 34; types: a1: table?
    local v1, v2

    if a1 ~= nil then
        v2 = a1

        for i, j in v2 do
            if j == "be86b44b-462a-41a2-a059-01411756f07d" then
                v1 = false
                v2 = {
                    regularPriceInRobux = 100,
                    productIdentifier = {namespace = "GamePass", targetIdentifier = "12345"},
                    priceInRobux = if not v1 then 100 else 80,
                }

                if v1 then
                    v2.discountInformation = {
                        originalPrice = 100,
                        totalDiscountPercentage = 20,
                        totalDiscountAmount = 20,
                        discounts = {
                            {
                                robuxDiscountAmount = 20,
                                robuxDiscountPercentage = 20,
                                discountCampaign = "sample-campaign",
                                localizedDiscountAttribution = "XX% offer",
                                discountType = "MARKETPLACE_OFFER",
                                discountId = "be86b44b-462a-41a2-a059-01411756f07d",
                            },
                        },
                    }
                end

                return {
                    items = {v2},
                    savingsSummary = if not v1 then nil else "Saving R$ XX",
                    availableOffers = {
                        {
                            offerId = "be86b44b-462a-41a2-a059-01411756f07d",
                            localizedDescription = "XX% off one item up to R$ XX",
                            expirationTimeUtc = DateTime.fromUnixTimestamp(DateTime.now().UnixTimestamp + 259200):ToIsoDate(),
                            selected = v1,
                        },
                    },
                }
            end
        end
    end

    v1 = true
    v2 = {
        regularPriceInRobux = 100,
        productIdentifier = {namespace = "GamePass", targetIdentifier = "12345"},
        priceInRobux = if not v1 then 100 else 80,
    }

    if v1 then
        v2.discountInformation = {
            originalPrice = 100,
            totalDiscountPercentage = 20,
            totalDiscountAmount = 20,
            discounts = {
                {
                    robuxDiscountAmount = 20,
                    robuxDiscountPercentage = 20,
                    discountCampaign = "sample-campaign",
                    localizedDiscountAttribution = "XX% offer",
                    discountType = "MARKETPLACE_OFFER",
                    discountId = "be86b44b-462a-41a2-a059-01411756f07d",
                },
            },
        }
    end

    return {
        items = {v2},
        savingsSummary = if not v1 then nil else "Saving R$ XX",
        availableOffers = {
            {
                offerId = "be86b44b-462a-41a2-a059-01411756f07d",
                localizedDescription = "XX% off one item up to R$ XX",
                expirationTimeUtc = DateTime.fromUnixTimestamp(DateTime.now().UnixTimestamp + 259200):ToIsoDate(),
                selected = v1,
            },
        },
    }
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 81
    -- upvalues: Promise (val), buildMockResponse (val)
    -- types: a2: number, a3: string, a4: table?, a5: table?
    if a4 ~= nil and #a4 ~= 0 then
        return Promise.resolve((buildMockResponse(a5)))
    end

    return Promise.resolve(nil)
end