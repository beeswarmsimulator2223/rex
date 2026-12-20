-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopItemFooter
-- Decompile time: 4.87 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(InExperienceShop.Types)

local initiateShopItemPurchase = require(InExperienceShop.initiateShopItemPurchase)
local FFlagCategoryLoggingInShopPurchase = require(InExperienceShop.Flags.FFlagCategoryLoggingInShopPurchase)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local FFlagLuaAppEnableGamePassFreeTrials = require(InExperienceShop.Flags.FFlagLuaAppEnableGamePassFreeTrials)
local u36 = {
    owned = "Feature.Catalog.Label.Owned",
    buy = "Feature.Catalog.Action.Buy",
    try = "Feature.Catalog.Action.Try",
}

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: useLocalization (val), u36 (val), React (val), FFlagCategoryLoggingInShopPurchase (val)
    -- upvalues: initiateShopItemPurchase (val), Button (val), ButtonVariant (val), InputSize (val)
    -- upvalues: FFlagLuaAppEnableGamePassFreeTrials (val)
    -- types: a1: table
    local v1 = useLocalization(u36)
    local v2 = a1.isOwned or false
    local purchaseCategoryLocation = a1.purchaseCategoryLocation
    local useCallback = React.useCallback
    local v3 = {a1.itemId, a1.itemType, a1.shopPageType, purchaseCategoryLocation}
    local v4 = useCallback(
        function()
            -- Line: 47
            -- upvalues: FFlagCategoryLoggingInShopPurchase (upval), purchaseCategoryLocation (val)
            -- upvalues: initiateShopItemPurchase (upval), a1 (val)
            if FFlagCategoryLoggingInShopPurchase and purchaseCategoryLocation ~= nil then
                initiateShopItemPurchase(a1.itemId, a1.itemType, a1.shopPageType, purchaseCategoryLocation)
                return
            end

            initiateShopItemPurchase(a1.itemId, a1.itemType, a1.shopPageType)
        end,
        v3
    )

    if v2 then
        return React.createElement(
            Button,
            {
                isDisabled = true,
                text = v1.owned,
                variant = ButtonVariant.Standard,
                size = InputSize.Small,
                width = UDim.new(1, 0),
                LayoutOrder = a1.LayoutOrder,
                onActivated = function() -- Line: 63
                end,
            }
        )
    end

    if FFlagLuaAppEnableGamePassFreeTrials and a1.showTry then
        local createElement_2 = React.createElement
        local v5 = {
            text = v1.try,
            variant = ButtonVariant.Standard,
            size = InputSize.Small,
            width = UDim.new(1, 0),
        }
        local onTryActivated = a1.onTryActivated
            or function() -- Line: 73
            end
        v5.onActivated = onTryActivated
        v5.isLoading = a1.isActionLoading
        local v6 = false

        if a1.isActionDisabled == true then
            v6 = a1.isActionLoading ~= true
        end

        v5.isDisabled = v6
        v5.LayoutOrder = a1.LayoutOrder

        return createElement_2(Button, v5)
    end

    return React.createElement(
        Button,
        {
            text = v1.buy,
            variant = ButtonVariant.Standard,
            size = InputSize.Small,
            width = UDim.new(1, 0),
            onActivated = v4,
            isDisabled = a1.isActionDisabled == true,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end)