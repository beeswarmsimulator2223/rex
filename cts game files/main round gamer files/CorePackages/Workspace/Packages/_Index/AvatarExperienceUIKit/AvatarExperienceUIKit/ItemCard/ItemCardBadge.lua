-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.ItemCard.ItemCardBadge
-- Decompile time: 2.05 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local ItemCardIcon = require(script.Parent.ItemCardIcon)

return function(a1)
    -- Line: 22
    -- upvalues: useTokens (val), React (val), Text (val), ItemCardIcon (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = {
        ItemCardBadgeCornerRadius = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0.5, 0)}
        ),
        Border = if not a1.displayBorder then
            nil
        else
            React.createElement(
                "UIStroke",
                {
                    Color = v2.Color.Stroke.Default.Color3,
                    Transparency = v2.Color.Stroke.Default.Transparency,
                    Thickness = v2.Stroke.Thick,
                }
            ),
        ItemCardBadgeLayout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, v2.Gap.XSmall),
            }
        ),
        ItemCardBadgePadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, v2.Padding.Small),
                PaddingRight = UDim.new(0, v2.Padding.Small),
                PaddingTop = UDim.new(0, v2.Padding.Small),
                PaddingBottom = UDim.new(0, v2.Padding.Small),
            }
        ),
    }

    for i, j in a1.content do
        if j.type ~= "text" then
            v1 = j.icon .. tostring(i)
            v3[v1] = (React.createElement(
                ItemCardIcon,
                {icon = j.icon, LayoutOrder = i}
            ))
        elseif j.text ~= "" then
            v1 = j.text .. tostring(i)
            v3[v1] = (React.createElement(
                Text,
                {
                    textStyle = v2.Color.Content.Emphasis,
                    fontStyle = v2.Typography.TitleSmall,
                    LayoutOrder = i,
                    Text = j.text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.fromScale(0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ))
        end
    end

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundColor3 = v2.Color.OverMedia.OverMedia_100.Color3,
            BackgroundTransparency = v2.Color.OverMedia.OverMedia_100.Transparency,
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.fromScale(0, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        v3
    )
end