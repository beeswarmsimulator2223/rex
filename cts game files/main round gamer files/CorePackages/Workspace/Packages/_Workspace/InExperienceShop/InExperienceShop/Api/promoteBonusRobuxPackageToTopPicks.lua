-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.promoteBonusRobuxPackageToTopPicks
-- Decompile time: 6.57 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local SharedFlags = require(Parent.SharedFlags)

require(InExperienceShop.Types)

local findTopPicksSectionIndex = require(InExperienceShop.Utils.findTopPicksSectionIndex)
local FFlagPromoteRobuxInTopPicks = require(InExperienceShop.Flags.FFlagPromoteRobuxInTopPicks)
local FFlagHideBonusInShopWhenNotClaimable = require(InExperienceShop.Flags.FFlagHideBonusInShopWhenNotClaimable)
local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
local FFlagEnableBonusJwtInShop = SharedFlags.FFlagEnableBonusJwtInShop
local BonusPromotionEligibility = require(InExperienceShop.Api.BonusPromotionEligibility)

local function findFirstBonusRobuxPackageWithPaymentSession(a1) -- Line: 18; types: a1: table
    local robuxPackages
    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        robuxPackages = j.robuxPackages

        if robuxPackages ~= nil then
            for k, n in robuxPackages do
                if n.bonusItem ~= nil then
                    return n, j.paymentSessionId, j.bonusJwt
                end
            end
        end
    end

    return nil, nil, nil
end

local function withoutFeaturedPromotion(a1) -- Line: 40; upvalues: findTopPicksSectionIndex (val); types: a1: table
    local v1 = findTopPicksSectionIndex(a1)

    if v1 == nil then
        return a1
    end

    local v2 = a1[v1]

    if v2.featuredRobuxPackage == nil then
        return a1
    end

    local v3 = table.clone(a1)
    v3[v1] = {
        id = v2.id,
        name = v2.name,
        items = v2.items,
        categoryType = v2.categoryType,
        stableCategoryId = v2.stableCategoryId,
        categoryGroup = v2.categoryGroup,
        robuxPackages = v2.robuxPackages,
    }

    return v3
end

local function canPromoteBonusPackage(a1, a2)
    -- Line: 73
    -- upvalues: BonusPromotionEligibility (val)
    -- types: a2: table
    local v1
    local bonusItem = a1.bonusItem

    if (if bonusItem == nil then
            nil
        else
            if bonusItem.type == "GamePass" then tostring(bonusItem.id) else nil)
            == nil
        or a1.bonusItemDetails == nil then
        return false
    end

    return a2[v1] == BonusPromotionEligibility.Eligible
end

return {
    findFirstBonusRobuxPackage = function(a1) -- Line: 35; upvalues: findFirstBonusRobuxPackageWithPaymentSession (val); types: a1: table
        return (findFirstBonusRobuxPackageWithPaymentSession(a1))
    end,
    getBonusGamePassId = function(a1) -- Line: 65
        local bonusItem = a1.bonusItem

        if bonusItem ~= nil and bonusItem.type == "GamePass" then
            return (tostring(bonusItem.id))
        end

        return nil
    end,
    withoutFeaturedPromotion = withoutFeaturedPromotion,
    promoteBonusRobuxPackageToTopPicks = function(a1, a2)
        -- Line: 96
        -- upvalues: FFlagEnableInExperienceShop (val), FFlagPromoteRobuxInTopPicks (val)
        -- upvalues: withoutFeaturedPromotion (val), findFirstBonusRobuxPackageWithPaymentSession (val)
        -- upvalues: FFlagEnableBonusJwtInShop (val), FFlagHideBonusInShopWhenNotClaimable (val)
        -- upvalues: findTopPicksSectionIndex (val), BonusPromotionEligibility (val)
        -- types: a1: table, a2: table
        if FFlagEnableInExperienceShop and FFlagPromoteRobuxInTopPicks then
            local v1, v2, v3
            local v4, v5, v6 = findFirstBonusRobuxPackageWithPaymentSession(a1)

            if v4 == nil then
                return (withoutFeaturedPromotion(a1))
            end

            if v5 == nil then
                v2 = FFlagEnableBonusJwtInShop

                if v2 then
                    v2 = false

                    if v6 ~= nil then
                        v2 = v6 ~= ""
                    end
                end
            else
                v2 = true

                if v5 == "" then
                    v2 = FFlagEnableBonusJwtInShop

                    if v2 then
                        v2 = false

                        if v6 ~= nil then
                            v2 = v6 ~= ""
                        end
                    end
                end
            end

            if FFlagHideBonusInShopWhenNotClaimable and not v2 then
                return (withoutFeaturedPromotion(a1))
            end

            local v7 = findTopPicksSectionIndex(a1)

            if v7 == nil then
                return (withoutFeaturedPromotion(a1))
            end

            local bonusItem = v4.bonusItem
            local v8 = if bonusItem == nil then
                nil
            else
                if bonusItem.type == "GamePass" then tostring(bonusItem.id) else nil

            if not (if v8 ~= nil then
                if v4.bonusItemDetails ~= nil then
                    a2[v8] == BonusPromotionEligibility.Eligible
                else
                    false
            else
                false) then
                return (withoutFeaturedPromotion(a1))
            end

            local v9 = a1[v7]
            local featuredRobuxPackage = v9.featuredRobuxPackage

            if featuredRobuxPackage ~= nil and featuredRobuxPackage.id == v4.id then
                v3 = v9.paymentSessionId == v5
                v1 = if not FFlagEnableBonusJwtInShop then true else v9.bonusJwt == v6

                if v3 and v1 then
                    return a1
                end
            end

            v3 = table.clone(a1)
            v1 = {
                id = v9.id,
                name = v9.name,
                items = v9.items,
                categoryType = v9.categoryType,
                stableCategoryId = v9.stableCategoryId,
                categoryGroup = v9.categoryGroup,
                paymentSessionId = v9.paymentSessionId,
                bonusJwt = v9.bonusJwt,
                robuxPackages = v9.robuxPackages,
                featuredRobuxPackage = v4,
            }

            if v5 ~= nil then
                v1.paymentSessionId = v5
            end

            if FFlagEnableBonusJwtInShop and v6 ~= nil then
                v1.bonusJwt = v6
            end

            v3[v7] = v1

            return v3
        end

        return (withoutFeaturedPromotion(a1))
    end,
}