-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.InlinePrompt
-- Decompile time: 13.30 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local UIBlox = require(Parent.UIBlox)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Responsive = require(Parent.Responsive)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Core = UIBlox.Core
local App = UIBlox.App
local useStyle = Core.Style.useStyle
local useTokens = Foundation.Hooks.useTokens
local FFlagSduiComponentsUseFoundationTokens = (require(Parent.SharedFlags)).FFlagSduiComponentsUseFoundationTokens
local Button = UIBlox.App.Button.Button
local Images = App.ImageSet.Images
local IconButton = App.Button.IconButton
local IconSize = App.ImageSet.Enum.IconSize
local ImageSetLabel = Core.ImageSet.ImageSetLabel
local getIconSize = App.ImageSet.getIconSize
local u47 = Images["icons/navigation/close"]

return function(a1)
    -- Line: 58
    -- upvalues: FFlagSduiComponentsUseFoundationTokens (val), useTokens (val), useStyle (val), getIconSize (val)
    -- upvalues: IconSize (val), React (val), Responsive (val), ImageSetLabel (val), normalizeFontFace (val)
    -- upvalues: Button (val), Cryo (val), IconButton (val), u47 (val)
    -- types: a1: table
    local Tokens = if not FFlagSduiComponentsUseFoundationTokens then
        useStyle().Tokens
    else
        useTokens()
    local v1 = if not a1.onDismiss then 0 else getIconSize(IconSize.Small)
    local v2 = (if not a1.iconImage then 0 else 36) + v1
    local v3 = React.useRef(nil)
    local v4 = Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)
    local createElement = React.createElement
    local v5 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v6 = {
        UILayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = if not v4 then
                    Enum.VerticalAlignment.Center
                else
                    Enum.VerticalAlignment.Top,
            }
        ),
    }
    v6.Icon = if not a1.iconImage then
        nil
    else
        React.createElement(
            ImageSetLabel,
            {
                LayoutOrder = 1,
                Selectable = false,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(36, 36),
                Image = a1.iconImage,
                ImageColor3 = Tokens.Color.Content.Emphasis.Color3,
                ImageTransparency = Tokens.Color.Content.Emphasis.Transparency,
            }
        )
    local createElement_4 = React.createElement
    local v7 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -v2, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v8 = {
        UILayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
            }
        ),
    }
    v8.UIPadding = React.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 12)}
    )
    v8.Text = React.createElement(
        "Frame",
        {LayoutOrder = 1, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY},
        {
            UIFlexItem = React.createElement(
                "UIFlexItem",
                {FlexMode = Enum.UIFlexMode.Fill}
            ),
            TextLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingRight = UDim.new(0, 12)}
            ),
            Title = React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    TextScaled = false,
                    Text = a1.titleMessage,
                    TextColor3 = Tokens.Color.Content.Emphasis.Color3,
                    TextTransparency = Tokens.Color.Content.Emphasis.Transparency,
                    TextSize = Tokens.Typography.CaptionLarge.FontSize,
                    FontFace = normalizeFontFace(Tokens.Typography.CaptionLarge.Font),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LineHeight = Tokens.LineHeight.LineHeight_140,
                }
            ),
            Subline = if not a1.sublineMessage then
                nil
            else
                React.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        TextScaled = false,
                        LineHeight = 1,
                        Text = a1.sublineMessage,
                        TextColor3 = Tokens.Color.Content.Default.Color3,
                        TextTransparency = Tokens.Color.Content.Default.Transparency,
                        TextSize = Tokens.Typography.BodySmall.FontSize,
                        FontFace = normalizeFontFace(Tokens.Typography.BodySmall.Font),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    }
                ),
        }
    )
    v8.Button = if v4 or not a1.buttonProps then
        nil
    else
        React.createElement(
            Button,
            Cryo.Dictionary.join(
                {
                    layoutOrder = 2,
                    size = UDim2.new(0, 0, 0, 0),
                    automaticSize = Enum.AutomaticSize.XY,
                },
                a1.buttonProps
            )
        )
    v6.MiddleFrame = createElement_4("Frame", v7, v8)
    v6.DismissButtonFrame = if not a1.onDismiss then
        nil
    else
        React.createElement(
            IconButton,
            {
                backgroundTransparency = 1,
                layoutOrder = 3,
                icon = u47,
                iconSize = IconSize.Small,
                size = UDim2.new(0, IconSize.Small, 0, IconSize.Small),
                onActivated = a1.onDismiss,
            }
        )
    local v9 = createElement("Frame", v5, v6)
    local createElement_15 = React.createElement
    v6 = {}
    local backgroundTransparency = a1.backgroundTransparency
        or Tokens.Color.Surface.Surface_300.Transparency
    v6.BackgroundTransparency = backgroundTransparency
    local backgroundColor3 = a1.backgroundColor3
        or Tokens.Color.Surface.Surface_300.Color3
    v6.BackgroundColor3 = backgroundColor3
    v6.AutomaticSize = Enum.AutomaticSize.Y
    v6.Size = UDim2.new(1, 0, 0, 0)
    v6.ref = v3
    local v10 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
    }
    local createElement_17 = React.createElement
    local Provider = Responsive.ContainerRef.Provider
    local v11 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 12),
                PaddingTop = UDim.new(0, 12),
                PaddingBottom = UDim.new(0, 12),
            }
        ),
        UILayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 12),
            }
        ),
        HorizontalContent = v9,
    }
    v11.Button = if not v4 or not a1.buttonProps then
        nil
    else
        React.createElement(
            Button,
            Cryo.Dictionary.join(
                {
                    fitContent = false,
                    layoutOrder = 2,
                    size = UDim2.new(1, 0, 0, 0),
                    automaticSize = Enum.AutomaticSize.XY,
                },
                a1.buttonProps
            )
        )
    v10.ContainerRef = createElement_17(
        Provider,
        {value = v3},
        v11
    )

    return createElement_15("Frame", v6, v10)
end