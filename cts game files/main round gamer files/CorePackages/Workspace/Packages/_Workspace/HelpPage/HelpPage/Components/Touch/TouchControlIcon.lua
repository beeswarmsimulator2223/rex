-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Touch.TouchControlIcon
-- Decompile time: 4.08 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return React.memo(function(a1) -- Line: 20; upvalues: Foundation (val), React (val); types: a1: table
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local diameter = if not a1.iconDiameter then v2.Size.Size_600 else a1.diameter
    local v3 = if a1.diameter == diameter then nil else a1.diameter / diameter
    local iconDiameter = a1.iconDiameter or v2.Size.Size_400
    local v4 = false

    if a1.showBackground ~= false then
        v4 = a1.assetId == nil
    end

    local Surface_100 = if not v4 then
        v2.Color.Content.Emphasis
    else
        if not a1.inverted then
            v2.Color.Surface.Surface_100
        else
            v2.Color.Content.Emphasis
    local Surface_100_2 = if not a1.inverted then
        v2.Color.Content.Muted
    else
        v2.Color.Surface.Surface_100
    local v5 = if not a1.disabled then 1 else 0.5
    local createElement = React.createElement
    local View = Foundation.View
    local v6 = {
        Size = UDim2.fromOffset(diameter, diameter),
        scale = v3,
        Position = a1.Position,
        AnchorPoint = a1.AnchorPoint,
        LayoutOrder = a1.LayoutOrder,
        tag = {
            ["align-x-center align-y-center radius-circle"] = v4,
            ["align-x-center align-y-center"] = not v4,
        },
        backgroundStyle = if not v4 then
            v2.Color.None
        else
            {
                Color3 = Surface_100_2.Color3,
                Transparency = 1 - (1 - Surface_100_2.Transparency) * v5,
            },
        testId = a1.testId .. "Container",
    }
    local v7 = {}

    if a1.assetId == nil then
        v1 = React.createElement(
            Foundation.Icon,
            {
                name = a1.name,
                variant = Foundation.Enums.IconVariant.Filled,
                size = iconDiameter,
                style = Surface_100,
                testId = a1.testId,
            }
        )
    else
        local createElement_2 = React.createElement
        local v8 = {
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            Image = a1.assetId,
            ImageTransparency = 1 - v5,
            ScaleType = Enum.ScaleType.Fit,
        }
        v8[React.Tag] = "data-testid=" .. a1.testId
        v1 = createElement_2("ImageLabel", v8)
    end

    v7.Icon = v1

    return createElement(View, v6, v7)
end)