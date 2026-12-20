-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.BulkPurchaseRequest
-- Decompile time: 17.57 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local useDesignTokens = require(Parent.Style).useDesignTokens
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FullPagePrompt = require(BulkPurchaseApp.Components.FullPagePrompt)
local PriceBox = require(BulkPurchaseApp.Components.PriceBox)
local LineItemLayout = require(BulkPurchaseApp.Components.LineItemLayout)
local FullPagePromptTwoPanelLayout = require(BulkPurchaseApp.Components.FullPagePromptTwoPanelLayout)
local Divider = require(BulkPurchaseApp.Components.Divider)
local FullPagePromptScrollList = require(BulkPurchaseApp.Components.FullPagePromptScrollList)
local FFlagFixVP8143 = require(BulkPurchaseApp.Flags.FFlagFixVP8143)
local FFlagBulkPurchaseEnablePurchaseOptions = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseEnablePurchaseOptions)
local FFlagAXAddPlusUpsellToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddPlusUpsellToBulkPurchase)
local FFlagAXAddOffersToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)
local FFlagBulkPurchaseTestPurchaseHint = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseTestPurchaseHint)
local ItemList = require(BulkPurchaseApp.Components.ItemList)

require(Parent.AvatarExperienceCommon)
require(Parent.RobloxSubscriptionPurchaseApp)

local ItemStatusKeyToLocalizationKey = require(BulkPurchaseApp.Enums.ItemStatusKeyToLocalizationKey)
require(BulkPurchaseApp.Store.Types)
require(script.Parent.BulkPurchaseRequestItem)
require(script.Parent.BulkPurchaseRequestOwnedItem)
require(script.Parent.BulkPurchaseRequestUnpurchasableItem)

local ItemPresentationMapper = require(script.Parent.ItemPresentationMapper)
local mapItemsToRowPresentation = ItemPresentationMapper.mapItemsToRowPresentation
local mapOwnedItemsToRowPresentation = ItemPresentationMapper.mapOwnedItemsToRowPresentation
local mapUnpurchasableItemsToRowPresentation = ItemPresentationMapper.mapUnpurchasableItemsToRowPresentation
local u116 = {
    heading = "CoreScripts.BulkPurchasePrompt.RequestPrompt.Heading",
    listHeading = "CoreScripts.BulkPurchasePrompt.RequestPrompt.ItemListPurchaseHeading",
    itemCount = "CoreScripts.BulkPurchasePrompt.RequestPrompt.ItemListPurchaseCount",
    itemOwned = "CoreScripts.BulkPurchasePrompt.RequestPrompt.ItemOwned",
}

return function(a1)
    -- Line: 72
    -- upvalues: useLocalization (val), u116 (val), React (val), LocalizationRoactContext (val)
    -- upvalues: ReactFocusNavigation (val), FFlagFixVP8143 (val), useDesignTokens (val)
    -- upvalues: ItemStatusKeyToLocalizationKey (val), mapItemsToRowPresentation (val)
    -- upvalues: FFlagBulkPurchaseEnablePurchaseOptions (val), mapOwnedItemsToRowPresentation (val)
    -- upvalues: mapUnpurchasableItemsToRowPresentation (val), FullPagePrompt (val), FullPagePromptTwoPanelLayout (val)
    -- upvalues: LineItemLayout (val), StyledTextLabel (val), FullPagePromptScrollList (val), ItemList (val)
    -- upvalues: Divider (val), PriceBox (val), FFlagAXAddPlusUpsellToBulkPurchase (val)
    -- upvalues: FFlagAXAddOffersToBulkPurchase (val), FFlagBulkPurchaseTestPurchaseHint (val)
    -- types: a1: table
    local v1, v2
    local v3 = useLocalization(u116)
    local v4 = React.useContext(LocalizationRoactContext)
    local u10, v5 = ReactFocusNavigation.useDefaultFocusBehavior()

    if not FFlagFixVP8143 then
        v1 = nil
    else
        local useCallback = React.useCallback
        v2 = {a1.purchaseButtonRef}
        v1 = useCallback(
            function(a1_2) -- Line: 77; upvalues: a1 (val), u10 (val)
                if typeof(a1.purchaseButtonRef) == "table" then
                    a1.purchaseButtonRef.current = a1_2
                end

                if typeof(u10) == "function" then
                    u10(a1_2)
                    return
                end

                if typeof(u10) == "table" then
                    u10.current = a1_2
                end
            end,
            v2
        )
    end

    local u21 = useDesignTokens()
    v2 = {
        LineHeight = u21.Typography.BodyLarge.LineHeight,
        Font = u21.Typography.TitleLarge.Font,
        FontSize = u21.Typography.BodyLarge.FontSize,
        LetterSpacing = u21.Typography.BodyLarge.LetterSpacing,
    }
    local Emphasis = u21.Color.Content.Emphasis
    local v6, u45 = React.useBinding(Vector2.new(0, 0))
    local v7 = useLocalization(ItemStatusKeyToLocalizationKey)
    local Success = u21.Color.System.Success
    local Alert = u21.Color.System.Alert
    local v8 = mapItemsToRowPresentation(a1.items, if not FFlagBulkPurchaseEnablePurchaseOptions then nil else v4)
    local v9 = {}
    local v10 = mapOwnedItemsToRowPresentation(a1.ownedItems, Emphasis, v3)
    local v11 = mapUnpurchasableItemsToRowPresentation(a1.unpurchasableItems, v7, Success, Alert)

    table.move(v10, 1, #v10, #v9 + 1, v9)
    table.move(v11, 1, #v11, #v9 + 1, v9)

    local v12 = not not (#v9 > 0)
    local createElement = React.createElement
    local v13 = {onClose = a1.onClose, title = v3.heading, ref = v5}
    local createElement_2 = React.createElement
    local v14 = {size = React.createBinding(UDim2.fromScale(1, 1))}
    local createElement_3 = React.createElement
    local v15 = {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v16 = React.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, u21.Size.Size_600),
        }
    )
    local createElement_5 = React.createElement
    local v17 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = 1,
    }

    v17[React.Change.AbsoluteSize] = function(a1) -- Line: 145; upvalues: u45 (val)
        u45(a1.AbsoluteSize)
    end

    local v18 = createElement_5(
        "Frame",
        v17,
        React.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, u21.Size.Size_250)}
        ),
        React.createElement(
            LineItemLayout,
            {
                LayoutOrder = 1,
                startSlot = React.createElement(
                    StyledTextLabel,
                    {fontStyle = v2, colorStyle = Emphasis, text = v3.listHeading}
                ),
                endSlot = React.createElement(
                    StyledTextLabel,
                    {
                        fontStyle = v2,
                        colorStyle = Emphasis,
                        text = v3.itemCount:gsub("{.*}", (tostring(#a1.items))),
                    }
                ),
            }
        )
    )
    local createElement_10 = React.createElement
    local v19 = {
        LayoutOrder = 2,
        size = v6:map(function(a1) -- Line: 169; upvalues: u21 (val); types: a1: userdata
            return UDim2.new(1, 0, 1, -(a1.Y + u21.Size.Size_600))
        end),
    }
    local v20 = React.createElement(
        ItemList,
        {items = v8}
    )
    local v21 = if not v12 then nil else React.createElement(
        ItemList,
        {items = v9}
    )
    v14.startSlot = createElement_3("Frame", v15, v16, v18, createElement_10(FullPagePromptScrollList, v19, v20, if not v12 then nil else React.createElement(Divider), v21))
    v14.endSlot = React.createElement(
        PriceBox,
        {
            currentBalance = a1.currentBalance,
            totalCost = a1.totalCost,
            discountInformation = a1.discountInformation,
            missingRobux = a1.currentBalance - a1.totalCost < 0,
            onAccept = a1.onAccept,
            buttonRef = if not FFlagFixVP8143 then u10 else v1,
            isDisabled = a1.isDisabled,
            shouldShowBlackbirdUpsellBanner = if not FFlagAXAddPlusUpsellToBulkPurchase then nil else a1.shouldShowBlackbirdUpsellBanner,
            blackbirdUpsellBannerProductInfo = if not FFlagAXAddPlusUpsellToBulkPurchase then nil else a1.blackbirdUpsellBannerProductInfo,
            onBlackbirdUpsellActivated = if not FFlagAXAddPlusUpsellToBulkPurchase then nil else a1.onBlackbirdUpsellActivated,
            offerData = if not FFlagAXAddOffersToBulkPurchase then nil else a1.offerData,
            toggleOfferSelected = if not FFlagAXAddOffersToBulkPurchase then nil else a1.toggleOfferSelected,
            isTestPurchase = if not FFlagBulkPurchaseTestPurchaseHint then nil else a1.isTestPurchase,
        }
    )

    return createElement(FullPagePrompt, v13, createElement_2(FullPagePromptTwoPanelLayout, v14))
end