-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardPriceLine
-- Decompile time: 8.85 ms

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local Text = Foundation.Text
local Icon = Foundation.Icon
local Badge = Foundation.Badge
local IconSize = Foundation.Enums.IconSize
local BadgeVariant = Foundation.Enums.BadgeVariant
local useTokens = Foundation.Hooks.useTokens
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local getLocalizedPrice = require(AvatarExperienceUIKit.ItemCard.Utils.getLocalizedPrice)
local FFlagAXDurablesFooter = AvatarExperienceFlags.FFlagAXDurablesFooter
local FFlagAXItemCardComponentsMemo = AvatarExperienceFlags.FFlagAXItemCardComponentsMemo
local FFlagAXIaBPlusExclusiveUpsell = AvatarExperienceFlags.FFlagAXIaBPlusExclusiveUpsell

local function renderIconTextPair(a1)
    -- Line: 89
    -- upvalues: React (val), Icon (val), IconSize (val), Text (val)
    -- types: a1: table
    local v1 = {}

    if a1.iconName then
        v1[a1.iconKey] = (React.createElement(
            Icon,
            {
                name = a1.iconName,
                style = a1.resolvedColorStyle,
                size = IconSize.Small,
                LayoutOrder = a1.iconLayoutOrder,
                testId = a1.iconKey,
            }
        ))
    end

    v1[a1.textKey] = (React.createElement(
        Text,
        {
            textStyle = a1.resolvedColorStyle,
            fontStyle = a1.tokens.Typography.BodyMedium,
            LayoutOrder = a1.textLayoutOrder,
            Text = a1.text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            AutomaticSize = Enum.AutomaticSize.XY,
            TextTruncate = Enum.TextTruncate.SplitWord,
        }
    ))

    return v1
end

local function renderContentChildren(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 116
    -- upvalues: getLocalizedPrice (val), FFlagAXIaBPlusExclusiveUpsell (val), renderIconTextPair (val)
    -- types: a1: table, a2: string, a3: number, a4: number
    local icon

    if a1.type == "price" then
        return (renderIconTextPair({
            iconName = "robux",
            text = getLocalizedPrice(a1.price),
            iconKey = ("%*%*"):format(a2, "RobuxIcon"),
            textKey = ("%*%*"):format(a2, "Amount"),
            iconLayoutOrder = a3,
            textLayoutOrder = if not icon then a3 else a4,
            resolvedColorStyle = a5,
            tokens = a6,
            designTokens = a7,
        }))
    end

    if a1.type == "timedOption" then
        icon = a1.icon
        return (renderIconTextPair({
            iconName = icon,
            text = a1.text,
            iconKey = ("%*%*"):format(a2, "TimedOptionIcon"),
            textKey = ("%*%*"):format(a2, "TimedOptionText"),
            iconLayoutOrder = a3,
            textLayoutOrder = if not icon then a3 else a4,
            resolvedColorStyle = a5,
            tokens = a6,
            designTokens = a7,
        }))
    end

    if a1.type ~= "text" then
        return {}
    end

    icon = if not FFlagAXIaBPlusExclusiveUpsell then nil else a1.icon

    return (renderIconTextPair({
        iconName = icon,
        text = a1.text,
        iconKey = ("%*%*"):format(a2, if not FFlagAXIaBPlusExclusiveUpsell then "Text" else "TextIcon"),
        textKey = ("%*%*"):format(a2, "Text"),
        iconLayoutOrder = a3,
        textLayoutOrder = if not icon then a3 else a4,
        resolvedColorStyle = a5,
        tokens = a6,
        designTokens = a7,
    }))
end

local function ItemCardPriceLine(a1)
    -- Line: 162
    -- upvalues: useTokens (val), useDesignTokens (val), React (val), Badge (val), BadgeVariant (val), IconSize (val)
    -- upvalues: FFlagAXDurablesFooter (val), renderContentChildren (val), Icon (val)
    -- upvalues: FFlagAXIaBPlusExclusiveUpsell (val), Text (val), getLocalizedPrice (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useDesignTokens()

    if a1.content.type == "badge" then
        return (React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.XY,
                LayoutOrder = a1.LayoutOrder,
            },
            {
                Padding = React.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, v2.Padding.XSmall)}
                ),
                Badge = React.createElement(
                    Badge,
                    {
                        text = a1.content.text,
                        variant = BadgeVariant.Neutral,
                        Position = UDim2.new(0, 0, 0, -v2.Gap.XXSmall),
                    }
                ),
            }
        ))
    end

    local colorStyle = if not a1.content then
        v2.Color.Content.Emphasis
    else
        if not a1.content.colorStyle then
            v2.Color.Content.Emphasis
        else
            a1.content.colorStyle
    local iconSize = if not a1.content then
        IconSize.Small
    else
        if not a1.content.iconSize then IconSize.Small else a1.content.iconSize
    local fontStyle = if not a1.content then
        v2.Typography.BodyMedium
    else
        if not a1.content.fontStyle then
            v2.Typography.BodyMedium
        else
            a1.content.fontStyle

    if FFlagAXDurablesFooter and a1.content.type == "multi" then
        local colorStyle_2, v4, v5
        local content = a1.content
        local v6 = {
            ItemCardPriceLineLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, v2.Gap.XXSmall),
                }
            ),
        }
        v1 = 1
        local v7 = nil
        local v8 = nil

        for i, j in content.contents, v7, v8 do
            if i > 1 then
                v4 = ("priceLineSpacer%*"):format(i)
                v6[v4] = (React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(v2.Gap.XSmall, 0),
                        LayoutOrder = v1,
                    }
                ))
                v1 = v1 + 1
            end

            if j.type ~= "badge" then
                colorStyle_2 = if not j.colorStyle then
                    v2.Color.Content.Emphasis
                else
                    j.colorStyle
                v5 = ("priceLine%*"):format(i)

                for k, n in (renderContentChildren(j, v5, v1, v1 + 1, colorStyle_2, v2, v3)) do
                    v6[k] = n
                end

                v1 = v1 + 2
            else
                v4 = ("priceLine%*Badge"):format(i)
                v6[v4] = (React.createElement(
                    Badge,
                    {
                        text = j.text,
                        variant = BadgeVariant.Neutral,
                        Position = UDim2.new(0, 0, 0, -v2.Gap.XXSmall),
                    }
                ))
                v1 = v1 + 1
            end
        end

        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.fromScale(1, 0),
                LayoutOrder = a1.LayoutOrder,
            },
            v6
        )
    end

    local createElement_8 = React.createElement
    v1 = {BackgroundTransparency = 1, BorderSizePixel = 0}
    v1.AutomaticSize = Enum.AutomaticSize.Y
    v1.Size = UDim2.fromScale(1, 0)
    v1.LayoutOrder = a1.LayoutOrder
    local v9 = {
        ItemCardPriceLineLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, v2.Gap.XXSmall),
            }
        ),
    }
    v9.ItemCardPriceLineRobuxIcon = if a1.content.type ~= "price" then
        nil
    else
        React.createElement(
            Icon,
            {
                name = "robux",
                LayoutOrder = 1,
                testId = "priceLineRobuxIcon",
                style = colorStyle,
                size = iconSize,
            }
        )
    v9.ItemCardPriceLineTextIcon = if not FFlagAXIaBPlusExclusiveUpsell
        or a1.content.type ~= "text" or not a1.content.icon then
        nil
    else
        React.createElement(
            Icon,
            {
                LayoutOrder = 1,
                testId = "priceLineTextIcon",
                name = a1.content.icon,
                style = colorStyle,
                size = iconSize,
            }
        )
    local createElement_12 = React.createElement
    local v10 = {LayoutOrder = 2, textStyle = colorStyle, fontStyle = fontStyle}
    local text = if a1.content.type ~= "price" then
        a1.content.text
    else
        getLocalizedPrice(a1.content.price)
    v10.Text = text
    v10.TextXAlignment = Enum.TextXAlignment.Left
    v10.TextYAlignment = Enum.TextYAlignment.Center
    v10.AutomaticSize = Enum.AutomaticSize.XY
    v10.TextTruncate = Enum.TextTruncate.SplitWord
    v9.ItemCardPriceLineAmount = createElement_12(Text, v10)

    return createElement_8("Frame", v1, v9)
end

if FFlagAXItemCardComponentsMemo then
    return (React.memo(ItemCardPriceLine))
end

return ItemCardPriceLine