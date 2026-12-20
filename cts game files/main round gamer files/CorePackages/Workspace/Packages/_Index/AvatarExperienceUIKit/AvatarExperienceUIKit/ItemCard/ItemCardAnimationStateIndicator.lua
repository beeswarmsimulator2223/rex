-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardAnimationStateIndicator
-- Decompile time: 2.58 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace

return function(a1) -- Line: 24; upvalues: useTokens (val), React (val), normalizeFontFace (val); types: a1: table
    local Emphasis, text, v1
    local v2 = useTokens()
    local v3 = {
        TabsLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalFlex = Enum.UIFlexAlignment.Fill,
                Padding = UDim.new(0, v2.Gap.XSmall),
            }
        ),
    }
    local text_2 = nil
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a1.states, v4, v5 do
        Emphasis = if not j.isSelected then
            v2.Color.Stroke.Muted
        else
            v2.Color.Stroke.Emphasis
        text = j.text
        v1 = ("%*-%*"):format(i, text)
        v3[v1] = (React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundColor3 = Emphasis.Color3,
                Transparency = Emphasis.Transparency,
                Size = UDim2.new(1, 0, 0, v2.Size.Size_150),
                LayoutOrder = i,
            }
        ))

        if j.isSelected then
            text_2 = j.text
        end
    end

    local createElement_2 = React.createElement
    v5 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ZIndex = v6.ZIndex,
    }
    local v7 = {
        ListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 0),
            }
        ),
    }
    v7.Padding = if v6.paddingTop or v6.paddingBottom or v6.paddingLeft then
        React.createElement(
            "UIPadding",
            {
                PaddingTop = v6.paddingTop,
                PaddingBottom = v6.paddingBottom,
                PaddingLeft = v6.paddingLeft,
                PaddingRight = v6.paddingRight,
            }
        )
    else
        if not v6.paddingRight then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingTop = v6.paddingTop,
                    PaddingBottom = v6.paddingBottom,
                    PaddingLeft = v6.paddingLeft,
                    PaddingRight = v6.paddingRight,
                }
            )
    v7.Tabs = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        v3
    )
    v7.Label = if not text_2 then
        nil
    else
        React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextWrapped = true,
                LayoutOrder = 2,
                Size = UDim2.fromScale(1, 0),
                Text = text_2,
                FontFace = normalizeFontFace(v2.Typography.TitleLarge.Font),
                TextSize = v2.Typography.TitleLarge.FontSize,
                TextColor3 = v2.Color.Content.Emphasis.Color3,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            }
        )

    return createElement_2("Frame", v5, v7)
end