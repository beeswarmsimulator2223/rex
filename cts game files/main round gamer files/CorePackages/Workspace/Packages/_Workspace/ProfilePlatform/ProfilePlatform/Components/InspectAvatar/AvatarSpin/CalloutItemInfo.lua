-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.AvatarSpin.CalloutItemInfo
-- Decompile time: 2.58 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local AvatarExperienceInspectAndBuy = require(Parent.AvatarExperienceInspectAndBuy)

require(Parent.Foundation)
require(ProfilePlatform.Common.Types)

local InspectAvatarUtils = require(script.Parent.Parent.InspectAvatarUtils)
require(script.Parent.CalloutScoring)

local getPriceLineContent = AvatarExperienceInspectAndBuy.Utils.getPriceLineContent
local isItemPurchasable = InspectAvatarUtils.isItemPurchasable
local getPriceStatus = InspectAvatarUtils.getPriceStatus
local PriceStatusEnum = InspectAvatarUtils.PriceStatusEnum

return {
    getStatusKind = function(a1) -- Line: 26; upvalues: getPriceStatus (val), PriceStatusEnum (val), isItemPurchasable (val)
        local v1 = getPriceStatus(a1)

        if not a1.isOwned and v1 ~= PriceStatusEnum.Owned then
            if not isItemPurchasable(a1) then
                return "unavailable"
            end

            if v1 == PriceStatusEnum.PurchaseFromResale then
                return "resale"
            end

            return "purchasable"
        end

        return "owned"
    end,
    getCurrentPriceLine = function(a1, a2, a3) -- Line: 40; upvalues: getPriceLineContent (val); types: a3: table
        local v1
        local v2 = getPriceLineContent(
            a1,
            a2,
            a3,
            {isShopContext = true}
        )

        if not v2 then
            return nil
        end

        for i = #v2, 1, -1 do
            v1 = v2[i]

            if not v1.strikethrough then
                if v1.type == "price" then
                    return {type = "price", price = v1.price, colorStyle = v1.colorStyle}
                end

                if v1.type == "text" then
                    return {type = "text", text = v1.text, colorStyle = v1.colorStyle}
                end
            end
        end

        return nil
    end,
}