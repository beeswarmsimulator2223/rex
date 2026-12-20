-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiTextPill
-- Decompile time: 3.14 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Colors = (require(Parent.Style)).Colors
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), React (val), Colors (val), normalizeFontFace (val)
    -- types: a1: table
    if a1.text and a1.text ~= "" then
        local layoutOrder = a1.layoutOrder
        local anchorPoint = a1.anchorPoint
        local position = a1.position
        local zIndex = a1.zIndex
        local backgroundColor3 = a1.backgroundColor3
        local backgroundTransparency = a1.backgroundTransparency
        local textColor3 = a1.textColor3
        local v1 = useTokens()
        local Small = v1.Padding.Small
        local XSmall = v1.Padding.XSmall
        local fontStyle = a1.fontStyle or v1.Typography.LabelSmall

        return React.createElement(
            "Frame",
            {
                [React.Tag] = "data-testid=--sdui-text-pill",
                ["BackgroundColor3"] = backgroundColor3 or Colors.White,
                ["BackgroundTransparency"] = backgroundTransparency or 0,
                ["Position"] = position,
                ["AnchorPoint"] = anchorPoint,
                ["LayoutOrder"] = layoutOrder,
                ["ZIndex"] = zIndex,
                ["AutomaticSize"] = Enum.AutomaticSize.XY,
            },
            {
                Corner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(1, 0)}
                ),
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, XSmall),
                        PaddingLeft = UDim.new(0, Small),
                        PaddingBottom = UDim.new(0, XSmall),
                        PaddingRight = UDim.new(0, Small),
                    }
                ),
                TextLabel = React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        TextWrapped = false,
                        Size = UDim2.new(0, 0, 0, fontStyle.FontSize * fontStyle.LineHeight),
                        AutomaticSize = Enum.AutomaticSize.X,
                        Text = a1.text,
                        TextColor3 = textColor3 or v1.LightMode.Content.Emphasis.Color3,
                        FontFace = normalizeFontFace(fontStyle.Font),
                        TextSize = fontStyle.FontSize,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                ),
            }
        )
    end

    return nil
end)