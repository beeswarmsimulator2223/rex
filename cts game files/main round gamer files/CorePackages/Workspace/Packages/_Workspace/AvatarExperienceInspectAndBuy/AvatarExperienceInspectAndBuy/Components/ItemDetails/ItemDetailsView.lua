-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemDetails.ItemDetailsView
-- Decompile time: 32.73 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local LocalizationService = game:GetService("LocalizationService")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local BundleAssetsList = require(AvatarExperienceInspectAndBuy.Components.ItemDetails.BundleAssetsList)
local Enums = Foundation.Enums
local ItemHeader = require(AvatarExperienceInspectAndBuy.Components.Common.ItemHeader)
local useConvertedItemData = require(AvatarExperienceInspectAndBuy.Hooks.useConvertedItemData)
local useItemExperienceInfo = require(AvatarExperienceInspectAndBuy.Hooks.useItemExperienceInfo)
local ControlBar = require(AvatarExperienceInspectAndBuy.Components.ItemDetails.ControlBar)
local ResellableInstancesLabel = require(AvatarExperienceInspectAndBuy.Components.ItemDetails.ResellableInstancesLabel)
local ItemInfoLabels = require(AvatarExperienceInspectAndBuy.Components.ItemDetails.ItemInfoLabels)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local useItemStatusLocalization = require(AvatarExperienceInspectAndBuy.Hooks.useItemStatusLocalization)
local itemDetailsUtils = require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)
local isCollectible = itemDetailsUtils.isCollectible
local isInExperienceCreationPlayable = itemDetailsUtils.isInExperienceCreationPlayable
local isTradeable = itemDetailsUtils.isTradeable
local getCreatorName = itemDetailsUtils.getCreatorName
local getOriginalPrice = itemDetailsUtils.getOriginalPrice
local getQuantitySold = itemDetailsUtils.getQuantitySold
local ViewportLayout = require(AvatarExperienceInspectAndBuy.Components.ItemsView.ViewportLayout)
local getItemThumbnailUrl = require(AvatarExperienceInspectAndBuy.Utils.getItemThumbnailUrl)
local SubheaderLabelPrice = require(AvatarExperienceInspectAndBuy.Components.Common.SubheaderLabelPrice)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)
local getPriceInRobux = itemDetailsUtils.getPriceInRobux
local isItemAvailableForTryOn = require(AvatarExperienceInspectAndBuy.Utils.isItemAvailableForTryOn)
local BackButton = require(AvatarExperienceInspectAndBuy.Components.Common.BackButton)
local formatNumber = require(AvatarExperienceInspectAndBuy.Utils.formatNumber)

require(AvatarExperienceInspectAndBuy.Types)

local ViewType = require(AvatarExperienceInspectAndBuy.Enums.ViewType)
local useTokens = Foundation.Hooks.useTokens

require(AvatarExperienceInspectAndBuy.Components.Common.BuyActionBar)
require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)

local function u119(a1, a2) -- Line: 70; upvalues: ViewType (val)
    if a1 == ViewType.WideLandscape then
        return {
            PaddingTop = UDim.new(0, a2.Padding.XSmall),
            PaddingLeft = UDim.new(0, a2.Padding.Medium),
            PaddingRight = UDim.new(0, a2.Padding.Medium),
            PaddingBottom = UDim.new(0, a2.Padding.XXLarge),
        }
    end

    if a1 == ViewType.Wide then
        return {
            PaddingTop = UDim.new(0, a2.Padding.XSmall),
            PaddingBottom = UDim.new(0, a2.Padding.XLarge),
            PaddingLeft = UDim.new(0, a2.Margin.Large * 2),
            PaddingRight = UDim.new(0, a2.Margin.Large * 2),
        }
    end

    return {
        PaddingTop = UDim.new(0, a2.Padding.XSmall),
        PaddingBottom = UDim.new(0, a2.Padding.XLarge),
        PaddingLeft = UDim.new(0, a2.Padding.XXLarge),
        PaddingRight = UDim.new(0, a2.Padding.XXLarge),
    }
end

local function u120(a1, a2) -- Line: 100; upvalues: ViewType (val)
    if a1 == ViewType.WideLandscape then
        return {
            left = UDim.new(0, a2.Padding.Large),
            right = UDim.new(0, a2.Padding.Large),
            bottom = UDim.new(0, a2.Padding.XXLarge),
        }
    end

    return {bottom = UDim.new(0, a2.Padding.XXLarge)}
end

local function u121(a1, a2, a3) -- Line: 120; upvalues: ViewType (val); types: a2: table
    if a1 == ViewType.Compact then
        return UDim2.new(1, 0, 1, -a2.buyActionBarOffset - a2.backButtonOffset - a3.Padding.Small)
    end

    return UDim2.new(1, 0, 1, -a2.backButtonOffset - a3.Padding.Small)
end

local function v1(a1) -- Line: 133; upvalues: ViewType (val)
    if a1 == ViewType.Wide then
        return 2.5
    end

    return 2
end

return function(a1)
    -- Line: 140
    -- upvalues: useTokens (val), useConvertedItemData (val), useItemExperienceInfo (val), getPriceStatus (val)
    -- upvalues: ViewType (val), useItemStatusLocalization (val), u119 (val), isCollectible (val), getQuantitySold (val)
    -- upvalues: getOriginalPrice (val), isTradeable (val), isInExperienceCreationPlayable (val), React (val)
    -- upvalues: Foundation (val), Enums (val), BackButton (val), u121 (val), ViewportLayout (val)
    -- upvalues: getItemThumbnailUrl (val), ItemHeader (val), u120 (val), SubheaderLabelPrice (val)
    -- upvalues: getCreatorName (val), formatNumber (val), getPriceInRobux (val), ControlBar (val)
    -- upvalues: NumberLocalization (val), LocalizationService (val), isItemAvailableForTryOn (val)
    -- upvalues: ResellableInstancesLabel (val), ItemInfoLabels (val), BundleAssetsList (val)
    -- types: a1: table
    local v1 = useTokens()
    local u5 = useConvertedItemData(a1.item)
    local u11 = useItemExperienceInfo(if not u5 then nil else u5.creatingUniverseId)
    local v2 = getPriceStatus(u5)
    local v3 = a1.view == ViewType.WideLandscape
    local v4 = a1.view == ViewType.Compact
    local v5 = a1.view == ViewType.Wide
    local v6 = useItemStatusLocalization(u5)
    local v7 = u119(a1.view, v1)
    local v8 = a1.buyActionBarOffset or 0
    local Size_1000 = v1.Size.Size_1000
    local v9 = {}
    local v10 = {
        key = "Category",
        isVisible = true,
        labelProps = {
            leftLabel = v6.category,
            rightLabel = if not u5 then "" else v6[u5.itemSubType],
        },
    }
    local v11 = {
        key = "QuantitySold",
        isVisible = isCollectible(u5),
        labelProps = {
            leftLabel = v6.quantitySold,
            rightLabel = getQuantitySold(u5, a1.formatNumber),
        },
    }
    local v12 = {
        key = "OriginalPrice",
        isVisible = isCollectible(u5),
        labelProps = {
            leftLabel = v6.originalPrice,
            rightLabel = getOriginalPrice(u5, v6.na, a1.formatNumber),
        },
    }
    local v13 = {key = "Tradeable", isVisible = isCollectible(u5)}
    local v14 = {leftLabel = v6.tradeable}
    local yes = if not isTradeable(u5) then v6.no else v6.yes
    v14.rightLabel = yes
    v13.labelProps = v14
    v9[1] = v10
    v9[2] = v11
    v9[3] = v12
    v9[4] = v13
    v12 = {key = "MadeIn", isVisible = isInExperienceCreationPlayable(u11)}
    v13 = {leftLabel = v6.madein}
    local createElement = React.createElement
    local View = Foundation.View
    local v15 = {
        LayoutOrder = 2,
        tag = "auto-xy",
        onActivated = function() -- Line: 197; upvalues: a1 (val), u11 (val)
            if a1.openAttributionOverlay then
                a1.openAttributionOverlay(u11)
            end
        end,
    }
    local v16 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v17 = {}
    local v18 = u11
        and React.createElement(
            Foundation.Text,
            {LayoutOrder = 1, tag = "auto-xy text-title-medium content-default", Text = u11.name}
        )
        or nil
    v17.ExperienceName = v18
    v18 = u11
        and React.createElement(
            Foundation.Icon,
            {
                LayoutOrder = 2,
                name = Enums.IconName.ArrowSmallRight,
                variant = Enums.IconVariant.Filled,
                size = Enums.IconSize.Medium,
                style = v1.Color.Content.Default,
            }
        )
        or nil
    v17.ArrowIcon = v18
    v16.AttributionLabel = createElement_2(
        View_2,
        {tag = "auto-xy row gap-small align-y-center"},
        v17
    )
    v13.rightLabel = createElement(View, v15, v16)
    v12.labelProps = v13

    table.insert(v9, v12)

    local createElement_5 = React.createElement
    local View_3 = Foundation.View
    v13 = {
        ButtonContainer = React.createElement(
            Foundation.View,
            {},
            {
                BackButton = React.createElement(
                    BackButton,
                    {
                        onBackButtonClick = a1.onItemDetailsClosed,
                        Size = UDim2.new(0, Size_1000, 1, 0),
                        Position = UDim2.new(0, v1.Padding.Small, 0, v1.Padding.Small),
                    }
                ),
            }
        ),
    }
    local createElement_8 = React.createElement
    v15 = {
        BackgroundTransparency = 1,
        ScrollBarThickness = 0,
        BorderSizePixel = 0,
        Size = u121(
            a1.view,
            {buyActionBarOffset = v8, backButtonOffset = Size_1000},
            v1
        ),
        Position = UDim2.new(0, 0, 0, Size_1000 + v1.Padding.Medium),
        CanvasSize = UDim2.new(1, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }
    v16 = {UIPadding = React.createElement("UIPadding", v7)}
    v16.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, v1.Padding.Small),
        }
    )
    v16.ViewportLayout = if v4 then
        React.createElement(
            ViewportLayout,
            {
                LayoutOrder = 1,
                view = a1.view,
                thumbnailUrl = getItemThumbnailUrl(a1.item) or "",
                viewportProps = {
                    Size = UDim2.new(0, v1.Size.Size_3000 * (if a1.view ~= ViewType.Wide then 2 else 2.5), 0, v1.Size.Size_3000 * (if a1.view ~= ViewType.Wide then 2 else 2.5)),
                },
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                renderTryOnViewport = a1.renderTryOnViewport,
                tryOnState = a1.tryOnState,
            }
        )
    else
        if not v5 then
            nil
        else
            React.createElement(
                ViewportLayout,
                {
                    LayoutOrder = 1,
                    view = a1.view,
                    thumbnailUrl = getItemThumbnailUrl(a1.item) or "",
                    viewportProps = {
                        Size = UDim2.new(0, v1.Size.Size_3000 * (if a1.view ~= ViewType.Wide then 2 else 2.5), 0, v1.Size.Size_3000 * (if a1.view ~= ViewType.Wide then 2 else 2.5)),
                    },
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    renderTryOnViewport = a1.renderTryOnViewport,
                    tryOnState = a1.tryOnState,
                }
            )
    local createElement_11 = React.createElement
    local v19 = {
        LayoutOrder = 1,
        headerHeight = v1.Size.Size_1300,
        purchaseButtonProps = a1.purchaseButtonProps,
        padding = u120(a1.view, v1),
    }
    v19.header = React.createElement(
        Foundation.Text,
        {
            LayoutOrder = 1,
            tag = "auto-xy text-heading-small content-emphasis text-truncate-end",
            Text = u5 and u5.name or "",
        }
    )
    v17 = if not v5 then
        React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-body-large content-emphasis text-truncate-end",
                Text = getCreatorName(u5),
            }
        )
    else
        React.createElement(
            SubheaderLabelPrice,
            {
                LayoutOrder = 2,
                subheaderText = {
                    leftSlotLabel = getCreatorName(u5),
                    rightSlotPrice = formatNumber(getPriceInRobux(u5, v2)),
                },
                priceStatus = v2,
            }
        )
    v19.subheader = v17
    v16.Header = createElement_11(ItemHeader, v19)
    local createElement_15 = React.createElement
    local View_5 = Foundation.View
    v17 = {
        UIPadding = if not v3 then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, v1.Padding.Large),
                    PaddingRight = UDim.new(0, v1.Padding.Large),
                }
            ),
    }
    local createElement_17 = React.createElement
    local v20 = {LayoutOrder = 1}
    local v21 = {
        LayoutOrder = 1,
        text = if not u5 then
            nil
        else
            if not u5.favoritesDetails then
                nil
            else
                if not u5.favoritesDetails.numFavorites then
                    nil
                else
                    NumberLocalization.abbreviate(u5.favoritesDetails.numFavorites, LocalizationService.RobloxLocaleId),
    }
    local Filled = if not u5 then
        Enums.IconVariant.Regular
    else
        if not u5.favoritesDetails then
            Enums.IconVariant.Regular
        else
            if not u5.favoritesDetails.isFavorited then
                Enums.IconVariant.Regular
            else
                Enums.IconVariant.Filled
    v21.iconVariant = Filled

    function v21.onActivated() -- Line: 325; upvalues: u5 (val), a1 (val)
        if u5 and u5.favoritesDetails then
            a1.onToggleFavorite(a1.item, u5.favoritesDetails.isFavorited or false)
        end
    end

    v20.favoritesBadge = v21

    if not u5 or not isItemAvailableForTryOn(a1.localPlayerModel, u5) then
        v21 = nil
    else
        v21 = {LayoutOrder = 2, text = v6.tryOn}
        local Filled_2 = if not a1.tryOnState.isTryOnEnabled then
            Enums.IconVariant.Regular
        else
            Enums.IconVariant.Filled
        v21.iconVariant = Filled_2

        function v21.onActivated() -- Line: 338; upvalues: u5 (val), a1 (val)
            if u5 then
                a1.onToggleTryOn({
                    itemId = u5.id,
                    itemType = u5.itemType,
                    itemSubType = u5.itemSubType,
                    assetsInBundle = u5.assetsInBundle,
                })
            end
        end
    end

    v20.tryOnBadge = v21
    v17.ControlBar = createElement_17(ControlBar, v20)
    v17.DescriptionLabel = React.createElement(
        Foundation.Text,
        {
            LayoutOrder = 3,
            tag = "auto-xy text-body-medium content-emphasis text-truncate-end text-align-x-left text-wrap padding-bottom-large padding-top-large",
            Text = if not u5 then "" else u5.description,
        }
    )
    v17.ResellableInstancesLabel = if not isCollectible(u5)
        or not u5
            or not u5.collectibleItemDetails
                or not (0 < u5.collectibleItemDetails.resellableCount) then
        nil
    else
        React.createElement(
            ResellableInstancesLabel,
            {
                LayoutOrder = 3,
                ownedItemsLabel = v6.ownedItems,
                padding = {top = UDim.new(0, v1.Padding.Large)},
            }
        )
    v17.ItemInfoLabels = React.createElement(
        ItemInfoLabels,
        {LayoutOrder = 5, itemInfoLabels = v9}
    )
    v17.BundleAssetsList = if not u5
        or not u5.assetsInBundle or not (#u5.assetsInBundle > 0) then
        nil
    else
        React.createElement(
            BundleAssetsList,
            {
                LayoutOrder = 6,
                itemData = u5,
                headerLabel = v6.includedParts,
                view = a1.view,
            }
        )
    v16.DetailsContainer = createElement_15(
        View_5,
        {tag = "auto-xy col align-x-left align-y-top gap-small", LayoutOrder = 2},
        v17
    )
    v13.ScrollingFrame = createElement_8("ScrollingFrame", v15, v16)

    return createElement_5(
        View_3,
        {tag = "size-full"},
        v13
    )
end