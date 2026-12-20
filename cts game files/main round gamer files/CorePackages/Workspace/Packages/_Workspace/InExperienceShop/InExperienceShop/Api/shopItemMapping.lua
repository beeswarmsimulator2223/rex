-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Api.shopItemMapping
-- Decompile time: 2.61 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)

local formatUpdatedDate = require(InExperienceShop.Utils.formatUpdatedDate)

local function toShopItemName(a1) -- Line: 74
    return a1.DisplayName or a1.Name
end

return {
    makeRequestKey = function(a1, a2) -- Line: 26; types: a1: number
        return (tostring(a1)) .. ":" .. tostring(a2)
    end,
    toShopItemThumbnail = function(a1) -- Line: 35
        if a1 == nil then
            return ""
        end

        return "rbxassetid://" .. tostring(a1)
    end,
    toShopItemCreator = function(a1) -- Line: 48
        if a1 == nil then
            return nil
        end

        return {name = a1.Name, hasVerifiedBadge = a1.HasVerifiedBadge == true}
    end,
    toShopItem = function(a1, a2, a3) -- Line: 78; upvalues: formatUpdatedDate (val); types: a3: number
        local v1
        local v2 = {
            isOwned = false,
            id = if a2 ~= "Product" then tostring(a3) else tostring(a1.ProductId),
        }
        local DisplayName = a1.DisplayName or a1.Name
        v2.name = DisplayName
        local IconImageAssetId = a1.IconImageAssetId
        v2.thumbnail = if IconImageAssetId ~= nil then
            "rbxassetid://" .. tostring(IconImageAssetId)
        else
            ""
        v2.price = a1.PriceInRobux
        local UserBasePriceInRobux = a1.UserBasePriceInRobux or a1.BasePriceInRobux
        v2.userBasePriceInRobux = UserBasePriceInRobux
        v2.description = a1.Description
        v2.updated = formatUpdatedDate(a1.Updated)
        v2.itemType = a2
        local Creator = a1.Creator

        if Creator ~= nil then
            v1 = {name = Creator.Name}
            v1.hasVerifiedBadge = Creator.HasVerifiedBadge == true
        else
            v1 = nil
        end

        v2.creator = v1

        return v2
    end,
}