-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Navigation.ShortcutBar.Shortcut
-- Decompile time: 6.53 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local UIBloxConfig = require(Parent_2.UIBloxConfig)
local React = require(Parent_3.React)
local Object = (require(Parent_3.LuauPolyfill)).Object
local Foundation = require(Parent_3.Foundation)
local useStyle = require(Parent_2.Core.Style.useStyle)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.ImageSet.getIconSize)
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local KeyLabel = require(Parent.Menu.KeyLabel.KeyLabel)
local ProgressIconAnimated = require(script.Parent.ProgressIconAnimated)

require(script.Parent.Types)

local u59 = {iconLabelGap = 6, actionTextSpacingLeading = 12}
u59.size = UDim2.fromOffset(0, 0)
u59.automaticSize = Enum.AutomaticSize.XY
local u65 = {
    hasProgress = false,
    animationTriggerTime = 0.3,
    animationKeyHoldingTime = 1.5,
    animationCoolDownTime = 0.75,
}

local function renderIcon(a1, a2)
    -- Line: 43
    -- upvalues: Foundation (val), UIBloxConfig (val), getIconSize (val), IconSize (val), React (val), KeyLabel (val)
    -- upvalues: ImageSetComponent (val), ProgressIconAnimated (val)
    -- types: a1: table
    local v1
    local layoutOrder = a1.layoutOrder
    local itemProps = a1.itemProps
    local v2 = Foundation.Hooks.useTokens()
    local Size_600 = if not UIBloxConfig.useTokenizedShortcutBar then
        getIconSize(IconSize.Medium)
    else
        v2.Size.Size_600
    local hasProgress = itemProps.hasProgress
    local v3 = nil

    if hasProgress then
        v3 = itemProps
    end

    local icon = itemProps.icon
    local X = nil
    local v4 = typeof(icon) == "EnumItem"
    local v5 = false

    if typeof(icon) == "table" then
        v5 = #icon > 0
    end

    if v4 or v5 then
        X = Enum.AutomaticSize.X
    end

    if v4 then
        v1 = React.createElement(
            KeyLabel,
            {iconThemeKey = "IconEmphasis", keyCode = icon}
        )
    elseif not v5 then
        v1 = React.createElement(
            ImageSetComponent.Label,
            {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Image = icon,
                ImageColor3 = a2.Theme.TextEmphasis.Color,
                ImageTransparency = a2.Theme.TextEmphasis.Transparency,
            }
        )
    else
        local v6
        local v7 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }

        for i, j in icon do
            v6 = "KeyLabel" .. i
            v7[v6] = (React.createElement(
                KeyLabel,
                {iconThemeKey = "IconEmphasis", keyCode = j, LayoutOrder = i}
            ))
        end

        v1 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
            },
            v7
        )
    end

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = layoutOrder,
            Size = UDim2.fromOffset(Size_600, Size_600),
            AutomaticSize = X,
        },
        {
            ProgressIcon = if not hasProgress then nil else React.createElement(ProgressIconAnimated, v3),
            Image = if not hasProgress then v1 else nil,
        }
    )
end

return function(a1)
    -- Line: 119
    -- upvalues: Object (val), u59 (val), u65 (val), useStyle (val), Foundation (val), React (val), UIBloxConfig (val)
    -- upvalues: GenericTextLabel (val), renderIcon (val)
    local v1 = Object.assign(
        {},
        u59,
        a1
    )
    local v2 = Object.assign(
        {},
        u65,
        v1.publicProps
    )
    local v3 = useStyle()
    local v4 = Foundation.Hooks.useTokens()
    local index = v1.index
    local createElement = React.createElement
    local v5 = {BorderSizePixel = 0, BackgroundTransparency = 1, LayoutOrder = index}
    local size = if not UIBloxConfig.enableShortcutCustomization then
        UDim2.fromOffset(0, 0)
    else
        v1.size
    v5.Size = size
    v5.AutomaticSize = if not UIBloxConfig.enableShortcutCustomization then
        Enum.AutomaticSize.XY
    else
        v1.automaticSize
    local v6 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, v1.iconLabelGap),
            }
        ),
    }
    v6.ActionText = if not v2.actionText then
        nil
    else
        React.createElement(
            "Frame",
            {
                LayoutOrder = 1,
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(0, 0),
                AutomaticSize = Enum.AutomaticSize.XY,
            },
            {
                Padding = React.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, v1.actionTextSpacingLeading)}
                ),
                Label = React.createElement(
                    GenericTextLabel,
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(0, 0),
                        AutomaticSize = Enum.AutomaticSize.XY,
                        Text = v2.actionText,
                        colorStyle = v3.Theme.TextEmphasis,
                        fontStyle = v3.Font.SubHeader1,
                    }
                ),
            }
        )
    local v7 = if not UIBloxConfig.enableShortcutCustomization or not v1.renderIcon then
        renderIcon(
            {layoutOrder = 2, itemProps = v2},
            v3
        )
    else
        v1.renderIcon({layoutOrder = 2})
    v6.Icon = v7
    local createElement_6 = React.createElement
    local v8 = {
        LayoutOrder = 3,
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(0, 0),
        AutomaticSize = Enum.AutomaticSize.XY,
        Text = v2.text,
    }
    v8.TextSize = if not UIBloxConfig.enableShortcutCustomization then
        if not UIBloxConfig.useTokenizedShortcutBar then nil else v4.FontSize.FontSize_50
    else
        if not v1.labelTextSize then
            if not UIBloxConfig.useTokenizedShortcutBar then nil else v4.FontSize.FontSize_50
        else
            v1.labelTextSize
    local labelColorStyle = if not UIBloxConfig.enableShortcutCustomization then
        v3.Theme.TextEmphasis
    else
        if not v1.labelColorStyle then v3.Theme.TextEmphasis else v1.labelColorStyle
    v8.colorStyle = labelColorStyle
    local labelFontStyle = if not UIBloxConfig.enableShortcutCustomization then
        v3.Font.SubHeader1
    else
        if not v1.labelFontStyle then v3.Font.SubHeader1 else v1.labelFontStyle
    v8.fontStyle = labelFontStyle
    v6.LabelText = createElement_6(GenericTextLabel, v8)

    return createElement("Frame", v5, v6)
end