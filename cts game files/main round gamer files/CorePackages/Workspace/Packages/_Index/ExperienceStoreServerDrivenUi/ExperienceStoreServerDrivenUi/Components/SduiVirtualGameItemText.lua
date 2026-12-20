-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Components.SduiVirtualGameItemText
-- Decompile time: 13.02 ms

local Parent = script:FindFirstAncestor("ExperienceStoreServerDrivenUi").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local TextSize = require(Parent.TextSize)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Tooltip = Foundation.Tooltip
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local u32 = {pendingReceiptTooltip = "Purchasing.PurchaseDialog.Message.PendingDeveloperProductOnHome"}

local function resolveTag(a1, a2) -- Line: 111; types: a1: string?, a2: string
    if typeof(a1) == "string" and a1 ~= "" then
        return a1
    end

    return a2
end

local function resolveIconStyle(a1, a2) -- Line: 118
    if a1 ~= nil then
        return a1
    end

    return a2
end

return React.memo(function(a1)
    -- Line: 127
    -- upvalues: useTokens (val), useLocalization (val), u32 (val), TextSize (val), React (val), View (val), Text (val)
    -- upvalues: Icon (val), IconName (val), Tooltip (val), PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local v4 = useLocalization(u32)
    local pendingReceiptsCountText = a1.pendingReceiptsCountText
    local v5 = false

    if typeof(pendingReceiptsCountText) == "string" then
        v5 = pendingReceiptsCountText ~= ""
    end

    local v6 = if not v5 then nil else pendingReceiptsCountText
    local pendingReceiptsTooltipText = a1.pendingReceiptsTooltipText
    local pendingReceiptTooltip = if not v5 then
        nil
    else
        if typeof(pendingReceiptsTooltipText) ~= "string" then
            v4.pendingReceiptTooltip
        else
            if pendingReceiptsTooltipText == "" then
                v4.pendingReceiptTooltip
            else
                pendingReceiptsTooltipText
    local v7 = false

    if typeof(a1.title) == "string" then
        v7 = a1.title ~= ""
    end

    local titleMaxLines = if a1.titleMaxLines == nil then
        2
    else
        if not (0 < a1.titleMaxLines) then 2 else a1.titleMaxLines
    local titleFontStyle = if a1.titleFontStyle == nil then
        v3.Typography.TitleMedium
    else
        a1.titleFontStyle
    local v8 = (TextSize.getTextSizeStore(false)).getTextSizeOffset(false)
    local v9 = if not v7 then
        0
    else
        math.ceil(titleMaxLines * (titleFontStyle.LineHeight * titleFontStyle.FontSize + v8))
    local v10 = false

    if typeof(a1.priceText) == "string" then
        v10 = a1.priceText ~= ""
    end

    local v11 = v10

    if v11 then
        v11 = false

        if a1.showBasePriceCrossed == true then
            v11 = false

            if a1.basePriceText ~= nil then
                v11 = a1.basePriceText ~= ""
            end
        end
    end

    local v12 = a1.hideRobuxIconInPrice == true
    local priceRobuxIconSize = if a1.priceRobuxIconSize == nil then "Small" else a1.priceRobuxIconSize
    local priceRobuxIconStyle = a1.priceRobuxIconStyle
    local Emphasis = v3.Color.Content.Emphasis
    local v13 = if priceRobuxIconStyle == nil then Emphasis else priceRobuxIconStyle
    local basePriceRobuxIconSize = if a1.basePriceRobuxIconSize == nil then
        "XSmall"
    else
        a1.basePriceRobuxIconSize
    local basePriceRobuxIconStyle = a1.basePriceRobuxIconStyle
    local Muted = v3.Color.Content.Muted
    local v14 = if basePriceRobuxIconStyle == nil then Muted else basePriceRobuxIconStyle
    local createElement = React.createElement
    local v15 = {LayoutOrder = a1.layoutOrder}
    local tag = a1.tag
    v15.tag = if typeof(tag) ~= "string" then
        "col fill auto-xy"
    else
        if tag == "" then "col fill auto-xy" else tag
    v15.testId = a1.testId
    local v16 = {}

    if not v7 then
        v1 = nil
    else
        local createElement_2 = React.createElement
        v2 = {
            LayoutOrder = 1,
            TextWrapped = true,
            Text = a1.title,
            TextTruncate = Enum.TextTruncate.AtEnd,
            fontStyle = titleFontStyle,
            Size = UDim2.new(1, 0, 0, v9),
        }
        local titleTag = a1.titleTag
        v2.tag = if typeof(titleTag) ~= "string" then
            "size-full-0 text-wrap text-align-x-left text-truncate-end content-emphasis"
        else
            if titleTag == "" then
                "size-full-0 text-wrap text-align-x-left text-truncate-end content-emphasis"
            else
                titleTag
        v2.testId = if not a1.testId then nil else ("%*--title"):format(a1.testId)
        v1 = createElement_2(Text, v2)
    end

    v16.Title = v1

    if not v10 and not v5 then
        v1 = nil
    else
        local v17, v18, v19, v20, v21, v22
        local createElement_3 = React.createElement
        v2 = {LayoutOrder = 2}
        local priceRowTag = a1.priceRowTag
        v2.tag = if typeof(priceRowTag) ~= "string" then
            "row align-y-center gap-small auto-xy"
        else
            if priceRowTag == "" then "row align-y-center gap-small auto-xy" else priceRowTag
        v2.testId = if not a1.testId then nil else ("%*--price-row"):format(a1.testId)
        local v23 = {}

        if not v10 then
            v17 = nil
        else
            local createElement_4 = React.createElement
            v18 = {LayoutOrder = 1}
            local currentPriceTag = a1.currentPriceTag
            v18.tag = if typeof(currentPriceTag) ~= "string" then
                "row align-y-center gap-xsmall auto-xy"
            else
                if currentPriceTag == "" then "row align-y-center gap-xsmall auto-xy" else currentPriceTag
            v18.testId = if not a1.testId then nil else ("%*--current-price"):format(a1.testId)
            v19 = {}

            if v12 then
                v20 = nil
            else
                v20 = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = IconName.Robux,
                        size = priceRobuxIconSize,
                        style = v13,
                        testId = if not a1.testId then nil else ("%*--price-robux-icon"):format(a1.testId),
                    }
                )
            end

            v19.RobuxIcon = v20
            local createElement_6 = React.createElement
            v21 = {LayoutOrder = 2, Text = a1.priceText}
            local priceTextTag = a1.priceTextTag
            v21.tag = if typeof(priceTextTag) ~= "string" then
                "auto-xy text-align-x-left text-body-medium content-emphasis"
            else
                if priceTextTag == "" then
                    "auto-xy text-align-x-left text-body-medium content-emphasis"
                else
                    priceTextTag
            v19.Price = createElement_6(Text, v21)
            v17 = createElement_4(View, v18, v19)
        end

        v23.CurrentPrice = v17

        if not v11 then
            v17 = nil
        else
            local createElement_7 = React.createElement
            v18 = {LayoutOrder = 2}
            local basePriceTag = a1.basePriceTag
            v18.tag = if typeof(basePriceTag) ~= "string" then
                "auto-xy"
            else
                if basePriceTag == "" then "auto-xy" else basePriceTag
            v18.testId = if not a1.testId then nil else ("%*--base-price"):format(a1.testId)
            v19 = {}
            local createElement_8 = React.createElement
            v21 = {}
            local basePriceContentTag = a1.basePriceContentTag
            v21.tag = if typeof(basePriceContentTag) ~= "string" then
                "row align-y-center gap-xsmall auto-xy"
            else
                if basePriceContentTag == "" then
                    "row align-y-center gap-xsmall auto-xy"
                else
                    basePriceContentTag
            local v24 = {
                RobuxIcon = React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = IconName.Robux,
                        size = basePriceRobuxIconSize,
                        style = v14,
                        testId = if not a1.testId then nil else ("%*--base-price-robux-icon"):format(a1.testId),
                    }
                ),
            }
            local createElement_10 = React.createElement
            v22 = {LayoutOrder = 2, Text = a1.basePriceText}
            local basePriceTextTag = a1.basePriceTextTag
            v22.tag = if typeof(basePriceTextTag) ~= "string" then
                "auto-xy text-align-x-left text-body-small content-muted"
            else
                if basePriceTextTag == "" then
                    "auto-xy text-align-x-left text-body-small content-muted"
                else
                    basePriceTextTag
            v24.Price = createElement_10(Text, v22)
            v19.Content = createElement_8(View, v21, v24)
            local createElement_11 = React.createElement
            v21 = {ZIndex = 2}
            local strikethroughTag = a1.strikethroughTag
            v21.tag = if typeof(strikethroughTag) ~= "string" then
                "bg-system-neutral position-center-center anchor-center-center"
            else
                if strikethroughTag == "" then
                    "bg-system-neutral position-center-center anchor-center-center"
                else
                    strikethroughTag
            v21.Size = UDim2.new(1, 0, 0, 1)
            v21.testId = if not a1.testId then
                nil
            else
                ("%*--base-price-strikethrough"):format(a1.testId)
            v19.Strikethrough = createElement_11(View, v21)
            v17 = createElement_7(View, v18, v19)
        end

        v23.BasePrice = v17

        if not v5 then
            v17 = nil
        else
            local createElement_12 = React.createElement
            v18 = {LayoutOrder = 3}
            local ownedCountTag = a1.ownedCountTag
            v18.tag = if typeof(ownedCountTag) ~= "string" then
                "row align-y-center gap-xsmall auto-xy"
            else
                if ownedCountTag == "" then "row align-y-center gap-xsmall auto-xy" else ownedCountTag
            v18.testId = if not a1.testId then nil else ("%*--owned-count"):format(a1.testId)
            v19 = {}

            if not v10 then
                v20 = nil
            else
                local createElement_13 = React.createElement
                v21 = {LayoutOrder = 1}
                local ownedCountSeparatorText = a1.ownedCountSeparatorText
                v21.Text = if typeof(ownedCountSeparatorText) ~= "string" then
                    "·"
                else
                    if ownedCountSeparatorText == "" then "·" else ownedCountSeparatorText
                local ownedCountSeparatorTag = a1.ownedCountSeparatorTag
                v21.tag = if typeof(ownedCountSeparatorTag) ~= "string" then
                    "auto-xy text-body-medium content-default"
                else
                    if ownedCountSeparatorTag == "" then
                        "auto-xy text-body-medium content-default"
                    else
                        ownedCountSeparatorTag
                v21.testId = if not a1.testId then
                    nil
                else
                    ("%*--owned-count-separator"):format(a1.testId)
                v20 = createElement_13(Text, v21)
            end

            v19.Dot = v20
            local createElement_14 = React.createElement
            v21 = {LayoutOrder = 2, title = ""}
            v21.text = pendingReceiptTooltip
            v21.side = PopoverSide.Top
            v21.align = PopoverAlign.Center
            local createElement_15 = React.createElement
            local v25 = {
                tag = "auto-xy",
                onStateChanged = function(a1) -- Line: 282
                end,
            }
            v25.testId = if not a1.testId then nil else ("%*--owned-count-tooltip"):format(a1.testId)
            v22 = {}
            local createElement_16 = React.createElement
            local v26 = {Text = v6}
            local ownedCountTextTag = a1.ownedCountTextTag
            v26.tag = if typeof(ownedCountTextTag) ~= "string" then
                "auto-xy text-body-medium content-muted"
            else
                if ownedCountTextTag == "" then "auto-xy text-body-medium content-muted" else ownedCountTextTag
            v26.testId = if not a1.testId then nil else ("%*--owned-count-label"):format(a1.testId)
            v22.Text = createElement_16(Text, v26)
            v19.Label = createElement_14(Tooltip, v21, createElement_15(View, v25, v22))
            v17 = createElement_12(View, v18, v19)
        end

        v23.OwnedCount = v17
        v1 = createElement_3(View, v2, v23)
    end

    v16.PriceRow = v1

    return createElement(View, v15, v16)
end)