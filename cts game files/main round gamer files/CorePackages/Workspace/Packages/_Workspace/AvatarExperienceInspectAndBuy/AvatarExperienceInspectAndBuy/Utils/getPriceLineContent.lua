-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.getPriceLineContent
-- Decompile time: 7.20 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent

require(Parent.AXCommon)
require(Parent.Foundation)

local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)

require(AvatarExperienceInspectAndBuy.Types)

local FFlagSocialEnableProfileInspectAndBuy = (require(Parent.SharedFlags)).FFlagSocialEnableProfileInspectAndBuy
local FFlagAXIaBDiscountPriceLine = require(Parent.AvatarExperienceFlags).FFlagAXIaBDiscountPriceLine
local FFlagAXIaBEnableShopContext = (require(Parent.AvatarExperienceFlags)).FFlagAXIaBEnableShopContext
local u35 = FFlagSocialEnableProfileInspectAndBuy or FFlagAXIaBEnableShopContext
local getPriceStatusInShop = if not u35 then
    nil
else
    require(AvatarExperienceInspectAndBuy.Utils.getPriceStatusInShop)

return function(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: u35 (val), getPriceStatusInShop (val), getPriceStatus (val), FFlagAXIaBDiscountPriceLine (val)
    -- upvalues: PriceStatus (val)
    -- types: a3: table, a4: table?
    local v1
    local v2 = {}

    if not u35 or not a4 or not a4.isShopContext then
        v1 = getPriceStatus(a1, true)
    else
        assert(not a4.disableResaleWhenStockIsAvailable, "disableResaleWhenStockIsAvailable is not applicable when isShopContext is true")

        v1 = getPriceStatusInShop(a1)
    end

    local v3 = nil

    if FFlagAXIaBDiscountPriceLine and a1.discountInformation then
        local discountInformation = a1.discountInformation

        if discountInformation.totalDiscountAmount and 0 < discountInformation.totalDiscountAmount then
            v3 = discountInformation
        end
    end

    local v4 = {}
    v4[PriceStatus.Owned] = {{type = "text", text = a3[PriceStatus.Owned]}}
    v4[PriceStatus.Free] = {{type = "text", text = a3[PriceStatus.Free]}}
    v4[PriceStatus.QuantityLimitReached] = {
        {
            type = "text",
            colorStyle = a2.Color.System.Warning,
            text = a3[PriceStatus.QuantityLimitReached],
        },
    }
    local InExperienceOnly = PriceStatus.InExperienceOnly
    local v5 = {
        {
            type = "text",
            text = a3[PriceStatus.InExperienceOnly],
            colorStyle = a2.Color.System.Warning,
        },
    }
    v4[InExperienceOnly] = v5
    local PurchaseFromRoblox = PriceStatus.PurchaseFromRoblox

    if not v3 then
        v5 = {{type = "price", price = a1.priceInRobux}}
    else
        v5 = {
            {
                type = "price",
                strikethrough = true,
                isOriginalPrice = true,
                price = v3.originalPrice,
            },
            {type = "price", price = a1.priceInRobux},
        }
    end

    v4[PurchaseFromRoblox] = v5
    local PurchaseFromResale = PriceStatus.PurchaseFromResale

    if not a1.isOffSale then
        v5 = {
            {type = "price", strikethrough = true, price = a1.priceInRobux},
            {
                type = "price",
                price = if not a1.collectibleItemDetails then
                    0
                else
                    a1.collectibleItemDetails.lowestResalePrice,
                colorStyle = a2.Color.System.Warning,
            },
        }
    else
        v5 = {
            {
                type = "price",
                price = if not a1.collectibleItemDetails then
                    0
                else
                    a1.collectibleItemDetails.lowestResalePrice,
            },
        }
    end

    v4[PurchaseFromResale] = v5
    v4[PriceStatus.SoldOut] = {
        {
            type = "text",
            text = a3[PriceStatus.SoldOut],
            colorStyle = a2.Color.System.Warning,
        },
    }
    v4[PriceStatus.OffSale] = {
        {
            type = "text",
            text = a3[PriceStatus.OffSale],
            colorStyle = a2.Color.System.Warning,
        },
    }
    v4[PriceStatus.Unavailable] = {
        {
            type = "text",
            text = a3[PriceStatus.Unavailable],
            colorStyle = a2.Color.System.Warning,
        },
    }

    if v4[v1] then
        v2 = v4[v1]
    end

    return v2
end