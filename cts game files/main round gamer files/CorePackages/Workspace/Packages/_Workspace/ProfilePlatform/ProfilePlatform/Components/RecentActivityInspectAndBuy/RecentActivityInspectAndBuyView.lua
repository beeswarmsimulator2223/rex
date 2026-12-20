-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.RecentActivityInspectAndBuy.RecentActivityInspectAndBuyView
-- Decompile time: 9.59 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dash = require(Parent.Dash)
local BuyActionBar = require(Parent.AvatarExperienceInspectAndBuy).Components.BuyActionBar
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(ProfilePlatform.Common.Types)

local InspectAvatarUtils = require(ProfilePlatform.Components.InspectAvatar.InspectAvatarUtils)
local ItemDisplayHelpers = require(ProfilePlatform.Components.InspectAvatar.ItemDisplayHelpers)
local CatalogItemRowCardContainer = require(ProfilePlatform.Components.InspectAvatar.CatalogItemRowCardContainer)
local RecentActivityPurchaseConfirmationDialog = require(script.Parent.RecentActivityPurchaseConfirmationDialog)
local RecentActivityInsufficientRobuxDialog = require(script.Parent.RecentActivityInsufficientRobuxDialog)
local Sheet = Foundation.Sheet
local View = Foundation.View
local Text = Foundation.Text
local Skeleton = Foundation.Skeleton
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local isItemPurchasable = InspectAvatarUtils.isItemPurchasable

return function(a1)
    -- Line: 53
    -- upvalues: useLocalization (val), ItemDisplayHelpers (val), React (val), Dash (val)
    -- upvalues: CatalogItemRowCardContainer (val), isItemPurchasable (val), Skeleton (val), Sheet (val)
    -- upvalues: DialogSize (val), Text (val), View (val), BuyActionBar (val), ButtonVariant (val)
    -- upvalues: RecentActivityPurchaseConfirmationDialog (val), RecentActivityInsufficientRobuxDialog (val)
    -- types: a1: table
    local id, v1
    local u257 = useLocalization({
        title = "Feature.Catalog.Label.BuyItems",
        buyWholeLook = "Feature.Profile.Header.BuyWholeLook",
        bundle = "Feature.Catalog.Label.Bundle",
        buyHeader = {
            "Feature.Profile.Header.InspectAndBuy.BuySection",
            numberOfSelectedItems = a1.purchaseSummary.count,
            totalNumberOfItems = #a1.displayItems,
        },
    })
    local v2 = useLocalization(ItemDisplayHelpers.PRICE_STATUS_LOCALIZATION_KEYS)
    local u17 = useLocalization(ItemDisplayHelpers.ASSET_TYPE_LOCALIZATION_KEYS)
    local u21 = useLocalization(ItemDisplayHelpers.BUNDLE_TYPE_LOCALIZATION_KEYS)
    local useMemo = React.useMemo
    local v3 = {u257.bundle, u17, u21}
    local v4 = useMemo(
        function() -- Line: 69; upvalues: u257 (val), Dash (upval), u17 (val), u21 (val)
            return {bundle = u257.bundle, assetTypeNames = Dash.join(u17, u21)}
        end,
        v3
    )
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in a1.displayItems, v6, v7 do
        id = j.id
        v1 = ("item_%*"):format(id)
        v5[v1] = (React.createElement(
            CatalogItemRowCardContainer,
            {
                rowHeight = 72,
                asset = j,
                index = i,
                isChecked = v8.selectedItems[id] == true,
                isPurchasable = isItemPurchasable(j),
                localizedStrings = v4,
                priceStatusLocalized = v2,
                onToggleItem = v8.onToggleItem,
                openItemDetails = v8.openItemDetails,
            }
        ))
    end

    v3 = React.useMemo(
        function() -- Line: 93; upvalues: React (upval), Skeleton (upval)
            local v1
            local v2 = {}

            for i = 1, 4 do
                v1 = ("Shimmer%*"):format(i)
                v2[v1] = (React.createElement(
                    Skeleton,
                    {Size = UDim2.new(1, 0, 0, 72), LayoutOrder = i}
                ))
            end

            return v2
        end,
        {}
    )
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v9 = {}
    local createElement_2 = React.createElement
    local Root = Sheet.Root
    local v10 = {onClose = v8.onClose, snapPoints = {1}, size = DialogSize.Large}
    local v11 = {
        Header = React.createElement(
            Sheet.Header,
            {hasCloseAffordance = true},
            {
                HeaderTitle = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-title-large text-align-x-center",
                        Text = u257.title,
                    }
                ),
            }
        ),
        Content = React.createElement(
            Sheet.Content,
            nil,
            {
                ItemList = if v8.isLoading then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = "col gap-large size-full-0 auto-y padding-bottom-large padding-top-medium",
                        },
                        v5
                    ),
                LoadingShimmer = if not v8.isLoading then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "col size-full-0 auto-y"},
                        v3
                    ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local Actions = Sheet.Actions
    local v12 = {}
    local createElement_7 = React.createElement
    local v13 = {}
    local createElement_8 = React.createElement
    local v14 = {
        priceLabel = {
            leftLabel = u257.buyHeader,
            priceInRobux = tostring(v8.purchaseSummary.totalPrice),
        },
    }
    local v15 = {purchaseButtonText = u257.buyWholeLook, onPurchase = v8.onBuyAll}
    local isLoading = v8.isLoading or v8.purchaseSummary.count == 0
    v15.isDisabled = isLoading
    v15.variant = ButtonVariant.Emphasis
    v14.purchaseButtonProps = v15
    v13.BuyBar = createElement_8(BuyActionBar, v14)
    v12.ActionBar = createElement_7(
        View,
        {tag = "size-full-2500"},
        v13
    )
    v11.Actions = createElement_6(Actions, nil, v12)
    v9.SheetRoot = createElement_2(Root, v10, v11)
    v9.PurchaseConfirmation = if not v8.isConfirmingPurchase then
        nil
    else
        React.createElement(
            RecentActivityPurchaseConfirmationDialog,
            {
                totalPrice = v8.purchaseSummary.totalPrice,
                isPurchasing = v8.isPurchasing,
                onConfirm = v8.onConfirmPurchase,
                onCancel = v8.onCancelPurchase,
            }
        )
    v9.InsufficientRobux = if not v8.isShowingInsufficientRobux then
        nil
    else
        React.createElement(
            RecentActivityInsufficientRobuxDialog,
            {
                totalPrice = v8.purchaseSummary.totalPrice,
                robuxBalance = v8.robuxBalance,
                onClose = v8.onDismissInsufficientRobux,
            }
        )

    return createElement(Fragment, nil, v9)
end