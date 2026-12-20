-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.usePurchaseButtonProps
-- Decompile time: 10.14 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local useConvertedItemData = require(AvatarExperienceInspectAndBuy.Hooks.useConvertedItemData)
local useItemStatusLocalization = require(AvatarExperienceInspectAndBuy.Hooks.useItemStatusLocalization)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)

require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)

local Foundation = require(Parent.Foundation)
require(AvatarExperienceInspectAndBuy.Types)

local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local itemDetailsUtils = require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)
local isCollectible = itemDetailsUtils.isCollectible
local calculatePurchaseStatusForItem = itemDetailsUtils.calculatePurchaseStatusForItem
local getPriceInRobux = itemDetailsUtils.getPriceInRobux
local formatNumber = require(AvatarExperienceInspectAndBuy.Utils.formatNumber)
local useRobloxPlusUpsell = require(AvatarExperienceInspectAndBuy.Hooks.useRobloxPlusUpsell)
local FFlagAXIaBPlusExclusiveUpsell = (require(Parent.AvatarExperienceFlags)).FFlagAXIaBPlusExclusiveUpsell

return function(a1)
    -- Line: 43
    -- upvalues: useConvertedItemData (val), getPriceStatus (val), useItemStatusLocalization (val)
    -- upvalues: FFlagAXIaBPlusExclusiveUpsell (val), useRobloxPlusUpsell (val), React (val), Foundation (val)
    -- upvalues: PriceStatus (val), isCollectible (val), calculatePurchaseStatusForItem (val), formatNumber (val)
    -- upvalues: getPriceInRobux (val)
    -- types: a1: table
    local u3 = useConvertedItemData(a1.selectedItem)
    local u6 = getPriceStatus(u3)
    local u9 = useItemStatusLocalization(u3)
    local u14 = if not FFlagAXIaBPlusExclusiveUpsell then nil else useRobloxPlusUpsell(u3)
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 51; upvalues: a1 (val), Foundation (upval)
            return {
                showRobuxIcon = false,
                purchaseButtonText = a1.purchaseButtonText,
                onPurchase = a1.onBulkPurchase,
                isDisabled = a1.isDisabled,
                variant = Foundation.Enums.ButtonVariant.Emphasis,
            }
        end,
        v1
    )
    local v3 = {a1, u6, u3, u14}
    local v4 = React.useMemo(
        function()
            -- Line: 63
            -- upvalues: u14 (val), Foundation (upval), u6 (val), PriceStatus (upval), u9 (val), u3 (val)
            -- upvalues: isCollectible (upval), calculatePurchaseStatusForItem (upval), a1 (val)
            if u14 then
                return {
                    isDisabled = false,
                    fitText = true,
                    testId = "--economy-avatar-experience-button-item-details-get-roblox-plus",
                    purchaseButtonText = u14.text,
                    variant = Foundation.Enums.ButtonVariant.Emphasis,
                    onPurchase = u14.onActivated,
                }
            end

            local v1 = true

            if u6 ~= PriceStatus.Free then
                v1 = true

                if u6 ~= PriceStatus.PurchaseFromRoblox then
                    v1 = u6 == PriceStatus.PurchaseFromResale
                end
            end

            local v2 = {purchaseButtonText = u9[u6], isDisabled = not v1}
            local Standard = if v1 then
                Foundation.Enums.ButtonVariant.Emphasis
            else
                Foundation.Enums.ButtonVariant.Standard
            v2.variant = Standard

            function v2.onPurchase()
                -- Line: 88
                -- upvalues: u3 (upval), isCollectible (upval), calculatePurchaseStatusForItem (upval), u6 (upval)
                -- upvalues: a1 (upval)
                if u3 then
                    local v1 = isCollectible(u3)
                    local v2 = calculatePurchaseStatusForItem(u3, u6)

                    a1.onPromptPurchase(u3.id, u3.itemType, v2.collectibleItemId, v2.collectibleLowestAvailableResaleProductId, v2.collectibleLowestAvailableResaleItemInstanceId, v2.collectibleLowestResalePrice, v1)
                end
            end

            return v2
        end,
        v3
    )

    if a1.selectedItem then
        return {
            purchaseButtonProps = v4,
            priceLabel = {
                leftLabel = a1.localizedStrings.total or "",
                priceInRobux = formatNumber(getPriceInRobux(u3, u6)),
            },
            priceStatus = u6,
        }
    end

    return {
        purchaseButtonProps = v2,
        priceLabel = {
            leftLabel = a1.localizedStrings.totalItems or "",
            priceInRobux = a1.formattedTotalPrice,
        },
    }
end