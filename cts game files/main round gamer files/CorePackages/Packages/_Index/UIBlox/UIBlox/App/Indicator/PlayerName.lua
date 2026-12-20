-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Indicator.PlayerName
-- Decompile time: 7.34 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local Cryo = require(Parent_3.Cryo)
local Foundation = require(Parent_3.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace

require(Parent.ImageSet.ImagesTypes)
require(Parent.Style.StyleTypes)

local Label = require(Parent_2.Core.ImageSet.ImageSetComponent).Label
local Skeleton = Foundation.Skeleton
local useStyle = require(Parent_2.Core.Style.useStyle)
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local OpenTypeSupport = require(Parent_2.Utility.OpenTypeSupport)

local function getStyleDefaults(a1) -- Line: 82
    return {
        iconLabelSpacing = a1.Size.Size_50,
        iconSize = a1.Size.Size_400,
        iconColorStyle = a1.Color.Content.Default,
        labelTypography = a1.Typography.CaptionMedium,
        labelColorStyle = a1.Color.Content.Default,
    }
end

local function getDisplayNameStyleDefaults(a1) -- Line: 92
    return {
        iconLabelSpacing = a1.Size.Size_50,
        iconSize = a1.Size.Size_400,
        labelTypography = a1.Typography.TitleLarge,
        labelColorStyle = a1.Color.Content.Emphasis,
    }
end

local function getUserNameStyleDefaults(a1) -- Line: 101
    return {
        iconLabelSpacing = a1.Size.Size_50,
        iconSize = a1.Size.Size_300,
        iconColorStyle = a1.Color.Content.Default,
        labelTypography = a1.Typography.CaptionMedium,
        labelColorStyle = a1.Color.Content.Default,
    }
end

local function NameItem(a1)
    -- Line: 111
    -- upvalues: Cryo (val), React (val), normalizeFontFace (val), Label (val), Skeleton (val), UIBloxConfig (val)
    -- types: a1: table
    local v1
    local layoutOrder = a1.layoutOrder
    local isReversed = a1.isReversed
    local itemProps = a1.itemProps
    local itemStyleDefaults = a1.itemStyleDefaults
    local icon = itemProps.icon
    local labelText = itemProps.labelText
    local useTextAsIcon = itemProps.useTextAsIcon
    local onActivated = itemProps.onActivated
    local isLoading = if itemProps.isLoading == nil then false else itemProps.isLoading
    local v2 = Cryo.Dictionary.join(
        itemStyleDefaults,
        itemProps.styleProps or {}
    )
    local iconLabelSpacing = v2.iconLabelSpacing
    local iconSize = v2.iconSize
    local iconColorStyle = v2.iconColorStyle or {}
    local labelTypography = v2.labelTypography
    local labelColorStyle = v2.labelColorStyle
    local FontSize_2 = nil

    if isLoading then
        FontSize_2 = if not icon then
            labelTypography.FontSize
        else
            math.max(iconSize, labelTypography.FontSize)
    end

    local v3 = nil

    if if isLoading then false else not not icon then
        v3 = if not useTextAsIcon then
            React.createElement(
                Label,
                {
                    BackgroundTransparency = 1,
                    Selectable = false,
                    LayoutOrder = if not isReversed then 1 else 2,
                    Size = UDim2.fromOffset(iconSize, iconSize),
                    Image = icon,
                    ImageColor3 = iconColorStyle.Color3,
                    ImageTransparency = if not iconColorStyle.Transparency then 0 else iconColorStyle.Transparency,
                }
            )
        else
            React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Selectable = false,
                    LayoutOrder = if not isReversed then 1 else 2,
                    Size = UDim2.fromOffset(iconSize, iconSize),
                    Text = icon,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    FontFace = normalizeFontFace(labelTypography.Font),
                    TextSize = iconSize,
                    TextColor3 = iconColorStyle.Color3,
                    TextTransparency = if not iconColorStyle.Transparency then 0 else iconColorStyle.Transparency,
                }
            )
    end

    local createElement_3 = React.createElement
    local v4 = {Text = if not v1 then nil else ""}
    v4.AutoButtonColor = if not v1 then nil else false
    v4.Size = UDim2.fromScale(1, 0)
    v4.AutomaticSize = Enum.AutomaticSize.Y
    v4.BackgroundTransparency = 1
    v4.LayoutOrder = layoutOrder
    v4.Selectable = not not v1
    local v5 = if not v1 then nil else onActivated
    v4[React.Event.Activated] = v5
    local v6 = {}
    local createElement_4 = React.createElement
    local v7 = {
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, iconLabelSpacing),
    }
    v6.ListLayout = createElement_4("UIListLayout", v7)
    v6.Shimmer = if not isLoading then
        nil
    else
        React.createElement(
            Skeleton,
            {Size = UDim2.new(1, 0, 0, FontSize_2)}
        )
    v6.Icon = v3

    if isLoading then
        v5 = nil
    else
        local createElement_6 = React.createElement
        v7 = {
            BackgroundTransparency = 1,
            Selectable = false,
            LayoutOrder = if not isReversed then 2 else 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Size = UDim2.fromScale(0, 0),
            Text = labelText,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = normalizeFontFace(labelTypography.Font),
            TextSize = labelTypography.FontSize,
            TextColor3 = labelColorStyle.Color3,
            TextTransparency = labelColorStyle.Transparency,
        }
        v7.OpenTypeFeatures = if not UIBloxConfig.enableOpenTypeSupport then
            nil
        else
            if not a1.openTypeFeatures then nil else a1.openTypeFeatures
        v5 = createElement_6("TextLabel", v7)
    end

    v6.Label = v5

    return createElement_3(if not (if isLoading then false else not not onActivated) then "Frame" else "TextButton", v4, v6)
end

return function(a1)
    -- Line: 216
    -- upvalues: useStyle (val), React (val), NameItem (val), UIBloxConfig (val), OpenTypeSupport (val)
    -- types: a1: table
    local v1
    local v2 = useStyle()
    local position = a1.position
    local anchorPoint = a1.anchorPoint
    local size = a1.size
    local automaticSize = a1.automaticSize or Enum.AutomaticSize.Y
    local layoutOrder = a1.layoutOrder
    local namesSpacing = a1.namesSpacing or v2.Tokens.Size.Size_100
    local displayNameItem = a1.displayNameItem
    local userNameItem = a1.userNameItem
    local vendorNameItem = a1.vendorNameItem
    local aliasItem = a1.aliasItem
    local createElement = React.createElement
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, namesSpacing),
    }
    v3.ListLayout = createElement_2("UIListLayout", v4)

    if not displayNameItem then
        v1 = nil
    else
        local createElement_3 = React.createElement
        v4 = {layoutOrder = 1, isReversed = true, itemProps = displayNameItem}
        local Tokens = v2.Tokens
        v4.itemStyleDefaults = {
            iconLabelSpacing = Tokens.Size.Size_50,
            iconSize = Tokens.Size.Size_400,
            labelTypography = Tokens.Typography.TitleLarge,
            labelColorStyle = Tokens.Color.Content.Emphasis,
        }
        v1 = createElement_3(NameItem, v4)
    end

    v3.DisplayName = v1

    if not userNameItem then
        v1 = nil
    else
        local createElement_4 = React.createElement
        v4 = {
            layoutOrder = 2,
            itemProps = userNameItem,
            openTypeFeatures = if not UIBloxConfig.enableOpenTypeSupport then
                nil
            else
                OpenTypeSupport:getUserNameStylisticAlternative(),
        }
        local Tokens_2 = v2.Tokens
        v4.itemStyleDefaults = {
            iconLabelSpacing = Tokens_2.Size.Size_50,
            iconSize = Tokens_2.Size.Size_300,
            iconColorStyle = Tokens_2.Color.Content.Default,
            labelTypography = Tokens_2.Typography.CaptionMedium,
            labelColorStyle = Tokens_2.Color.Content.Default,
        }
        v1 = createElement_4(NameItem, v4)
    end

    v3.UserName = v1

    if not vendorNameItem then
        v1 = nil
    else
        local createElement_5 = React.createElement
        v4 = {layoutOrder = 3, itemProps = vendorNameItem}
        local Tokens_3 = v2.Tokens
        v4.itemStyleDefaults = {
            iconLabelSpacing = Tokens_3.Size.Size_50,
            iconSize = Tokens_3.Size.Size_400,
            iconColorStyle = Tokens_3.Color.Content.Default,
            labelTypography = Tokens_3.Typography.CaptionMedium,
            labelColorStyle = Tokens_3.Color.Content.Default,
        }
        v1 = createElement_5(NameItem, v4)
    end

    v3.VendorName = v1

    if not aliasItem then
        v1 = nil
    else
        local createElement_6 = React.createElement
        v4 = {layoutOrder = 4, itemProps = aliasItem}
        local Tokens_4 = v2.Tokens
        v4.itemStyleDefaults = {
            iconLabelSpacing = Tokens_4.Size.Size_50,
            iconSize = Tokens_4.Size.Size_400,
            iconColorStyle = Tokens_4.Color.Content.Default,
            labelTypography = Tokens_4.Typography.CaptionMedium,
            labelColorStyle = Tokens_4.Color.Content.Default,
        }
        v1 = createElement_6(NameItem, v4)
    end

    v3.Alias = v1

    return createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Selectable = false,
            Position = position,
            AnchorPoint = anchorPoint,
            Size = size,
            AutomaticSize = automaticSize,
            LayoutOrder = layoutOrder,
        },
        v3
    )
end