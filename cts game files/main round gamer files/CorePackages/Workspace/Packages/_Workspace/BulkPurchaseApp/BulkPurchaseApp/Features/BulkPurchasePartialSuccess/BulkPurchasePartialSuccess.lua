-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchasePartialSuccess.BulkPurchasePartialSuccess
-- Decompile time: 14.25 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDesignTokens = require(Parent.Style).useDesignTokens
local UIBlox = require(Parent.UIBlox)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local FullPagePrompt = require(BulkPurchaseApp.Components.FullPagePrompt)
local FullPagePromptTwoPanelLayout = require(BulkPurchaseApp.Components.FullPagePromptTwoPanelLayout)
local Divider = require(BulkPurchaseApp.Components.Divider)
local ItemListHeader = require(BulkPurchaseApp.Components.ItemListHeader)
local FullPagePromptScrollList = require(BulkPurchaseApp.Components.FullPagePromptScrollList)
local Box = require(BulkPurchaseApp.Components.Box)
local PriceBoxLine_DEPRECATED = require(BulkPurchaseApp.Components.PriceBoxLine_DEPRECATED)

require(Parent.Style)

local ItemCardThumbnail = (require(Parent.AvatarExperienceUIKit)).ItemCardComponents.ItemCardThumbnail
local ItemList = require(BulkPurchaseApp.Components.ItemList)

require(Parent.AvatarExperienceCommon)

local ItemStatusToItemStatusKey = require(BulkPurchaseApp.Enums.ItemStatusToItemStatusKey)
local ItemStatusKeyToLocalizationKey = require(BulkPurchaseApp.Enums.ItemStatusKeyToLocalizationKey)

local function toCardPropsWithId(a1, a2) -- Line: 32; types: a2: string
    local v1 = table.clone(a1)
    v1.id = a2

    return v1
end

local u83 = {
    heading = "CoreScripts.BulkPurchasePrompt.PartialPurchaseCompletedPrompt.Heading",
    unsuccessfulHeading = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorHeading",
    notice = "CoreScripts.BulkPurchasePrompt.PartialPurchaseCompletedPrompt.Notice",
    itemListSuccessfulCount = "CoreScripts.BulkPurchasePrompt.PartialPurchaseCompletedPrompt.ItemListSuccessfulCount",
    itemListUnsuccessfulCount = "CoreScripts.BulkPurchasePrompt.PartialPurchaseCompletedPrompt.ItemListUnsuccessfulCount",
    itemListSuccessfulHeading = "CoreScripts.BulkPurchasePrompt.PartialPurchaseCompletedPrompt.ItemListSuccessfulHeading",
    itemListUnsuccessfulHeading = "CoreScripts.BulkPurchasePrompt.PartialPurchaseCompletedPrompt.ItemListUnsuccessfulHeading",
    robuxSpent = "CoreScripts.BulkPurchasePrompt.PartialPurchaseCompletedPrompt.PriceBox.RobuxSpent",
    currentBalance = "CoreScripts.BulkPurchasePrompt.PartialPurchaseCompletedPrompt.PriceBox.CurrentBalance",
    dismissCTA = "CoreScripts.BulkPurchasePrompt.PartialPurchaseCompletedPrompt.PriceBox.DismissCTA",
}

local function mapTokens(a1) -- Line: 58
    return {
        boxBackground = a1.Color.Surface.Surface_100.Color3,
        boxPadding = a1.Size.Size_600,
        boxCornerRadius = a1.Radius.Medium,
        buttonMarginTop = a1.Size.Size_400,
        buttonHeight = a1.Size.Size_900,
        lineItemSpacing = a1.Size.Size_100,
        noticeFontStyle = a1.Typography.BodyLarge,
        noticeColorStyle = a1.Color.Content.Muted,
        noticeMarginBottom = a1.Size.Size_600,
        successColor = a1.Color.System.Success,
        failureColor = a1.Color.System.Alert,
    }
end

local function mapBulkPurchasePartialSuccessItemsToRowPresentation(a1, a2, a3, a4)
    -- Line: 74
    -- upvalues: ItemStatusToItemStatusKey (val), React (val), ItemCardThumbnail (val)
    -- types: a1: table, a2: table
    local id, v1, v2, v3, v4
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8, v9, v10 = a2, a3, a4

    for i, j in a1, v6, v7 do
        v1 = v8[ItemStatusToItemStatusKey[j.status]]
        v2 = if j.status ~= Enum.MarketplaceItemPurchaseStatus.Success then v10 else v9
        v3 = {
            presentationSlot = React.createElement(
                ItemCardThumbnail,
                {url = j.image}
            ),
            title = j.name,
            priceLineContent = {{type = "text", text = v1, colorStyle = v2}},
        }
        id = j.id
        v4 = table.clone(v3)
        v4.id = id

        table.insert(v5, v4)
    end

    return v5
end

return function(a1)
    -- Line: 111
    -- upvalues: useDesignTokens (val), mapTokens (val), useLocalization (val), u83 (val)
    -- upvalues: ItemStatusKeyToLocalizationKey (val), React (val), FullPagePrompt (val), StyledTextLabel (val)
    -- upvalues: FullPagePromptTwoPanelLayout (val), FullPagePromptScrollList (val), ItemListHeader (val)
    -- upvalues: ItemList (val), mapBulkPurchasePartialSuccessItemsToRowPresentation (val), Divider (val), Box (val)
    -- upvalues: PriceBoxLine_DEPRECATED (val), Button (val), ButtonType (val)
    -- types: a1: table
    local u3 = useDesignTokens(mapTokens)
    local v1 = useLocalization(u83)
    local v2 = useLocalization(ItemStatusKeyToLocalizationKey)
    local v3, u17 = React.useBinding(Vector2.new(0, 0))
    local v4 = #a1.successfulItems > 0
    local createElement = React.createElement
    local v5 = {onClose = a1.onDismiss}
    local heading = if not v4 then v1.unsuccessfulHeading else v1.heading
    v5.title = heading
    local v6 = React.createElement(
        "UIListLayout",
        {
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, u3.noticeMarginBottom),
        }
    )
    local createElement_3 = React.createElement
    local v7 = {
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    }

    v7[React.Change.AbsoluteSize] = function(a1) -- Line: 137; upvalues: u17 (val)
        u17(a1.AbsoluteSize)
    end

    local v8 = createElement_3(
        "Frame",
        v7,
        React.createElement(
            StyledTextLabel,
            {
                layoutOrder = 1,
                fontStyle = u3.noticeFontStyle,
                colorStyle = u3.noticeColorStyle,
                text = v1.notice,
                automaticSize = Enum.AutomaticSize.XY,
            }
        )
    )
    local createElement_5 = React.createElement
    local v9 = {
        LayoutOrder = 2,
        size = v3:map(function(a1) -- Line: 151; upvalues: u3 (val); types: a1: userdata
            return UDim2.new(1, 0, 1, -(a1.Y + u3.noticeMarginBottom))
        end),
    }
    local createElement_6 = React.createElement
    local v10 = {LayoutOrder = 1, size = React.createBinding(UDim2.fromScale(1, 1))}
    local v11 = React.createElement(
        ItemListHeader,
        {
            LayoutOrder = 1,
            heading = v1.itemListUnsuccessfulHeading,
            itemCount = v1.itemListUnsuccessfulCount:gsub("{.*}", (tostring(#a1.unsuccessfulItems))),
        }
    )
    local v12 = React.createElement(
        ItemList,
        {
            LayoutOrder = 2,
            items = mapBulkPurchasePartialSuccessItemsToRowPresentation(a1.unsuccessfulItems, v2, u3.successColor, u3.failureColor),
        }
    )
    local v13 = if not v4 then
        nil
    else
        React.createElement(
            ItemListHeader,
            {
                LayoutOrder = 4,
                heading = v1.itemListSuccessfulHeading,
                itemCount = v1.itemListSuccessfulCount:gsub("{.*}", (tostring(#a1.successfulItems))),
            }
        )
    local v14 = if not v4 then
        nil
    else
        React.createElement(
            ItemList,
            {
                LayoutOrder = 5,
                items = mapBulkPurchasePartialSuccessItemsToRowPresentation(a1.successfulItems, v2, u3.successColor, u3.failureColor),
            }
        )
    v9.startSlot = createElement_6(
        FullPagePromptScrollList,
        v10,
        v11,
        v12,
        if not v4 then nil else React.createElement(
            Divider,
            {LayoutOrder = 3}
        ),
        v13,
        v14
    )
    v9.endSlot = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, u3.buttonMarginTop),
            }
        ),
        React.createElement(
            Box,
            {
                BorderSizePixel = 0,
                padding = u3.boxPadding,
                cornerRadius = UDim.new(0, u3.boxCornerRadius),
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = u3.boxBackground,
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        Padding = UDim.new(0, u3.lineItemSpacing),
                    }
                ),
                RobuxSpent = React.createElement(
                    PriceBoxLine_DEPRECATED,
                    {
                        highlight = true,
                        LayoutOrder = 1,
                        text = v1.robuxSpent,
                        amount = a1.robuxSpent,
                    }
                ),
                CurrentBalance = React.createElement(
                    PriceBoxLine_DEPRECATED,
                    {
                        LayoutOrder = 2,
                        text = v1.currentBalance,
                        amount = a1.currentBalance,
                    }
                ),
            }
        ),
        React.createElement(
            Button,
            {
                text = v1.dismissCTA,
                onActivated = a1.onDismiss,
                buttonType = ButtonType.PrimarySystem,
                size = UDim2.new(1, 0, 0, u3.buttonHeight),
            }
        )
    )

    return createElement(FullPagePrompt, v5, v6, v8, createElement_5(FullPagePromptTwoPanelLayout, v9))
end