-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils
-- Decompile time: 4.55 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local ItemRestrictions = require(Parent.AXCommon).Enums.ItemRestrictions
local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local VerifiedBadges = require(Parent.VerifiedBadges)
local Constants = require(AvatarExperienceInspectAndBuy.Constants)

require(AvatarExperienceInspectAndBuy.Types)

return {
    isCollectible = function(a1) -- Line: 17; upvalues: ItemRestrictions (val)
        if not a1 or not a1.itemRestrictions then
            return false
        end

        local v1 = a1.itemRestrictions[ItemRestrictions.Collectible]
        local v2 = a1.itemRestrictions[ItemRestrictions.Limited]
        local v3 = a1.itemRestrictions[ItemRestrictions.LimitedUnique]

        if not v1 and not v2 and not v3 then
            return false
        end

        return true
    end,
    isInExperienceCreationPlayable = function(a1) -- Line: 37; upvalues: Constants (val)
        local playabilityStatus = if not a1 then nil else a1.playabilityStatus

        if playabilityStatus and Constants.ShowPlayableAttributionMapper[playabilityStatus] then
            return true
        end

        return false
    end,
    isTradeable = function(a1) -- Line: 76; upvalues: ItemRestrictions (val)
        return a1
            and a1.itemRestrictions
                and (a1.itemRestrictions[ItemRestrictions.Limited]
                    or a1.itemRestrictions[ItemRestrictions.LimitedUnique])
    end,
    getPriceInRobux = function(a1, a2) -- Line: 85; upvalues: PriceStatus (val)
        if a1 and a2 == PriceStatus.PurchaseFromResale and a1.collectibleItemDetails then
            return a1.collectibleItemDetails.lowestResalePrice
        end

        if a1 then
            return a1.priceInRobux
        end

        return nil
    end,
    getItemWidth = function(a1, a2, a3) -- Line: 93; types: a1: number, a2: number, a3: number
        local v1 = math.floor((a1 - (a2 - 1) * a3) / a2)

        if v1 < 0 then
            return 0
        end

        return v1
    end,
    getCreatorName = function(a1) -- Line: 103; upvalues: VerifiedBadges (val)
        if a1
            and a1.creator
            and a1.creator.creatorHasVerifiedBadge
            and a1.creator.creatorName then
            return (("%*%*"):format(a1.creator.creatorName, VerifiedBadges.emoji.verified))
        end

        if a1 and a1.creator and a1.creator.creatorName then
            return a1.creator.creatorName
        end

        return ""
    end,
    getOriginalPrice = function(a1, a2, a3) -- Line: 113; types: a2: string, a3: function
        if a1 and a1.isOffSale then
            return a2
        end

        if a1 and a1.priceInRobux then
            return a3(a1.priceInRobux)
        end

        return ""
    end,
    getQuantitySold = function(a1, a2) -- Line: 123; types: a2: function
        if a1
            and a1.collectibleItemDetails
            and a1.collectibleItemDetails.totalQuantity
            and a1.collectibleItemDetails.unitsAvailableForConsumption then
            return (a2(a1.collectibleItemDetails.totalQuantity - a1.collectibleItemDetails.unitsAvailableForConsumption))
                .. "/" .. a2(a1.collectibleItemDetails.totalQuantity)
        end

        return ""
    end,
    calculatePurchaseStatusForItem = function(a1, a2) -- Line: 55; upvalues: PriceStatus (val)
        local lowestResalePrice = nil
        local collectibleLowestAvailableResaleProductId = nil
        local collectibleLowestAvailableResaleItemInstanceId = nil

        if a2 == PriceStatus.PurchaseFromResale and a1.collectibleItemDetails then
            lowestResalePrice = a1.collectibleItemDetails.lowestResalePrice
            collectibleLowestAvailableResaleProductId = a1.collectibleItemDetails.collectibleLowestAvailableResaleProductId
            collectibleLowestAvailableResaleItemInstanceId = a1.collectibleItemDetails.collectibleLowestAvailableResaleItemInstanceId
        end

        return {
            collectibleItemId = a1.collectibleItemId,
            collectibleLowestResalePrice = lowestResalePrice,
            collectibleLowestAvailableResaleProductId = collectibleLowestAvailableResaleProductId,
            collectibleLowestAvailableResaleItemInstanceId = collectibleLowestAvailableResaleItemInstanceId,
        }
    end,
    shouldShowPriceLabel = function(a1) -- Line: 147; upvalues: PriceStatus (val)
        local v1 = true

        if a1 ~= nil then
            v1 = true

            if a1 ~= PriceStatus.PurchaseFromResale then
                v1 = a1 == PriceStatus.PurchaseFromRoblox
            end
        end

        return v1
    end,
}