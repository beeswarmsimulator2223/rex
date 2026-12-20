-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.adCampaignEligibilityUtils
-- Decompile time: 7.07 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.AdCampaignEligibility)
require(Parent.DataHydration.CreatorAgentChat)

local FFlagEnablePaidAds = require(BuildExperience.Flags.FFlagEnablePaidAds)

local function isUsableOffer(a1) -- Line: 32
    local v1 = false

    if typeof(a1) == "table" then
        if a1.campaignOption ~= "feedback" then
            v1 = false

            if a1.campaignOption == "plays" then
                if a1.fundingType == "free" then
                    v1 = false

                    if typeof(a1.durationDays) == "number" then
                        v1 = false

                        if a1.durationDays % 1 == 0 then
                            v1 = false

                            if 0 < a1.durationDays then
                                v1 = false

                                if typeof(a1.priceRobux) == "number" then
                                    v1 = false

                                    if a1.priceRobux % 1 == 0 then
                                        v1 = false

                                        if 0 <= a1.priceRobux then
                                            v1 = true

                                            if a1.fundingType ~= "free" then
                                                v1 = 0 < a1.priceRobux
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                else
                    v1 = false

                    if a1.fundingType == "paid" then
                        v1 = false

                        if typeof(a1.durationDays) == "number" then
                            v1 = false

                            if a1.durationDays % 1 == 0 then
                                v1 = false

                                if 0 < a1.durationDays then
                                    v1 = false

                                    if typeof(a1.priceRobux) == "number" then
                                        v1 = false

                                        if a1.priceRobux % 1 == 0 then
                                            v1 = false

                                            if 0 <= a1.priceRobux then
                                                v1 = true

                                                if a1.fundingType ~= "free" then
                                                    v1 = 0 < a1.priceRobux
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        elseif a1.fundingType == "free" then
            v1 = false

            if typeof(a1.durationDays) == "number" then
                v1 = false

                if a1.durationDays % 1 == 0 then
                    v1 = false

                    if 0 < a1.durationDays then
                        v1 = false

                        if typeof(a1.priceRobux) == "number" then
                            v1 = false

                            if a1.priceRobux % 1 == 0 then
                                v1 = false

                                if 0 <= a1.priceRobux then
                                    v1 = true

                                    if a1.fundingType ~= "free" then
                                        v1 = 0 < a1.priceRobux
                                    end
                                end
                            end
                        end
                    end
                end
            end
        else
            v1 = false

            if a1.fundingType == "paid" then
                v1 = false

                if typeof(a1.durationDays) == "number" then
                    v1 = false

                    if a1.durationDays % 1 == 0 then
                        v1 = false

                        if 0 < a1.durationDays then
                            v1 = false

                            if typeof(a1.priceRobux) == "number" then
                                v1 = false

                                if a1.priceRobux % 1 == 0 then
                                    v1 = false

                                    if 0 <= a1.priceRobux then
                                        v1 = true

                                        if a1.fundingType ~= "free" then
                                            v1 = 0 < a1.priceRobux
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function getSelectableOffers(a1) -- Line: 45; upvalues: isUsableOffer (val)
    if a1 ~= nil and typeof(a1.offers) == "table" then
        local v1
        local v2 = nil
        local v3 = nil
        local v4 = nil
        local v5 = nil

        for i, j in a1.offers, v4, v5 do
            v1 = isUsableOffer(j)

            if v1 then
                v1 = true

                if j.fundingType ~= "paid" then
                    v1 = false

                    if j.fundingType == "free" then
                        v1 = 0 < a1.freeCreditsRemaining
                    end
                end
            end

            if not v1 then
                if v1 and j.campaignOption == "plays" then
                    v3 = j
                end
            elseif j.campaignOption == "feedback" then
                v2 = j
            elseif v1 and j.campaignOption == "plays" then
                v3 = j
            end
        end

        if v2 == nil and v3 == nil then
            return nil
        end

        return {feedback = v2, plays = v3}
    end

    return nil
end

local function isEligibleForFreePromotion(a1) -- Line: 73; upvalues: FFlagEnablePaidAds (val), isUsableOffer (val)
    if a1 ~= nil and a1.userEligible == true and a1.universeEligible == true then
        if not FFlagEnablePaidAds then
            return a1.cardType == "promote_free"
        end

        if typeof(a1.offers) ~= "table" then
            return false
        end

        for i, j in a1.offers do
            if isUsableOffer(j) and j.fundingType == "free" then
                return true
            end
        end

        return false
    end

    return false
end

return {
    getDefaultOffer = function(a1) -- Line: 23
        if a1.feedback ~= nil and a1.feedback.fundingType == "free" then
            return a1.feedback
        end

        if a1.plays ~= nil and a1.plays.fundingType == "free" then
            return a1.plays
        end

        return a1.feedback or a1.plays
    end,
    isEligibleForFreePromotion = isEligibleForFreePromotion,
    freeCreditsRemaining = function(a1) -- Line: 91
        if a1 ~= nil then
            return a1.freeCreditsRemaining
        end

        return 0
    end,
    hasFreeCredit = function(a1) -- Line: 97
        return 0 < (if a1 == nil then 0 else a1.freeCreditsRemaining)
    end,
    hasUsableOffer = function(a1) -- Line: 104; upvalues: FFlagEnablePaidAds (val), getSelectableOffers (val)
        if FFlagEnablePaidAds then
            return getSelectableOffers(a1) ~= nil
        end

        local offer = if a1 == nil then nil else a1.offer
        local v1 = false

        if offer ~= nil then
            v1 = 0 < offer.durationDays
        end

        return v1
    end,
    getSelectableOffers = getSelectableOffers,
    canCreateCampaign = function(a1)
        -- Line: 112
        -- upvalues: FFlagEnablePaidAds (val), getSelectableOffers (val), isEligibleForFreePromotion (val)
        if a1 ~= nil and a1.userEligible == true and a1.universeEligible == true then
            if FFlagEnablePaidAds then
                return getSelectableOffers(a1) ~= nil
            end

            local v1 = isEligibleForFreePromotion(a1)

            if v1 then
                v1 = 0 < (if a1 == nil then 0 else a1.freeCreditsRemaining)

                if v1 then
                    if FFlagEnablePaidAds then
                        return getSelectableOffers(a1) ~= nil
                    end

                    local offer = if a1 == nil then nil else a1.offer
                    v1 = false

                    if offer ~= nil then
                        v1 = 0 < offer.durationDays
                    end
                end
            end

            return v1
        end

        return false
    end,
    campaignSheetTerms = function(a1, a2) -- Line: 122; upvalues: FFlagEnablePaidAds (val), getSelectableOffers (val); types: a2: number
        local offer = if a1 == nil then nil else a1.offer
        return {
            runStartMs = a2,
            durationDays = if offer == nil then nil else offer.durationDays,
            estimatedPriceRobux = if offer == nil then nil else offer.displayAmountRobux,
            campaignOffers = if not FFlagEnablePaidAds then nil else getSelectableOffers(a1),
        }
    end,
}