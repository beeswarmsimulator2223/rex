-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiDivider
-- Decompile time: 2.80 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local FFlagSduiDividerThemeAwareStroke = require(Parent.SharedFlags).FFlagSduiDividerThemeAwareStroke

return React.memo(function(a1)
    -- Line: 22
    -- upvalues: FFlagSduiDividerThemeAwareStroke (val), useTokens (val), React (val)
    -- types: a1: table
    local v1 = if not FFlagSduiDividerThemeAwareStroke then nil else useTokens()
    local size = a1.size
    local layoutOrder = a1.layoutOrder
    local position = a1.position
    local anchorPoint = a1.anchorPoint
    local backgroundColor3 = a1.backgroundColor3
    local backgroundTransparency = a1.backgroundTransparency

    return React.createElement(
        "Frame",
        {
            Size = size or UDim2.new(1, 0, 0, 1),
            LayoutOrder = layoutOrder,
            Position = position,
            AnchorPoint = anchorPoint,
            BackgroundColor3 = if not FFlagSduiDividerThemeAwareStroke then
                backgroundColor3 or Color3.new(1, 1, 1)
            else
                backgroundColor3 or v1.Color.Stroke.Default.Color3,
            BackgroundTransparency = if not FFlagSduiDividerThemeAwareStroke then
                backgroundTransparency or 0.85
            else
                backgroundTransparency or v1.Color.Stroke.Default.Transparency,
            BorderSizePixel = 0,
            [React.Tag] = "data-testid=--sdui-divider",
        }
    )
end)