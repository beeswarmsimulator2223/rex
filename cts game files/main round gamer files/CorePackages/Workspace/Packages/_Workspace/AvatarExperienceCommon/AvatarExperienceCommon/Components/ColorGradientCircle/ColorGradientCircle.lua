-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.ColorGradientCircle.ColorGradientCircle
-- Decompile time: 3.37 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local generateColorSequence = require(script.Parent.Utils.generateColorSequence)
local u25 = game:DefineFastFlag("AXColorGradientRenderFlatWithJustOneColor", false)

return function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), React (val), u25 (val), Foundation (val), generateColorSequence (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local createElement = React.createElement
    local v3 = {
        BackgroundTransparency = 0,
        Size = a1.Size,
        Position = a1.Position,
        AnchorPoint = a1.AnchorPoint,
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {CornerRadius = UDim.new(0.5, 0)}
    v4.UICorner = createElement_2("UICorner", v5)

    if not u25 or #a1.Colors ~= 1 then
        local createElement_4 = React.createElement
        v5 = {Rotation = a1.Rotation or 45, Color = generateColorSequence(a1.Colors)}
        local Transparency = a1.Transparency or NumberSequence.new(0)
        v5.Transparency = Transparency
        local Offset = a1.Offset or Vector2.new(0, 0)
        v5.Offset = Offset
        v1 = createElement_4("UIGradient", v5)
    else
        v1 = React.createElement(
            Foundation.View,
            {
                tag = "size-full-full radius-circle",
                backgroundStyle = {Transparency = 0, Color3 = a1.Colors[1]},
            }
        )
    end

    v4.UIGradient = v1
    v4.UIStroke = if not a1.hasBorder then
        nil
    else
        React.createElement(
            "UIStroke",
            {Thickness = 2, Color = v2.Color.System.Contrast.Color3}
        )

    return createElement("Frame", v3, v4)
end