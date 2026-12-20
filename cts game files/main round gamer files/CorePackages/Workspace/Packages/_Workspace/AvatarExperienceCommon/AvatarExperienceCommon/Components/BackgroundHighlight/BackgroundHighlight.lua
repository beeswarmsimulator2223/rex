-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.BackgroundHighlight.BackgroundHighlight
-- Decompile time: 3.38 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local u32 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.1, 1),
    NumberSequenceKeypoint.new(0.9, 1),
    (NumberSequenceKeypoint.new(1, 0)),
})
local u51 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.6, 1),
    NumberSequenceKeypoint.new(0.85, 0.15),
    (NumberSequenceKeypoint.new(1, 0)),
})

local function Gradient(a1) -- Line: 32; upvalues: useTokens (val), React (val); types: a1: table
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = 1,
            BackgroundColor3 = (useTokens()).Color.Surface.Surface_0.Color3,
            Size = UDim2.fromScale(1, 1),
        },
        {
            UIGradient = React.createElement(
                "UIGradient",
                {Rotation = a1.Rotation, Transparency = a1.Transparency}
            ),
        }
    )
end

return function(a1) -- Line: 48; upvalues: React (val), Gradient (val), u51 (val), u32 (val); types: a1: table
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1.2, 1.2),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = a1.highlightColor.Transparency,
            BackgroundColor3 = a1.highlightColor.Color3,
            ZIndex = a1.ZIndex or 0,
        },
        {
            TriangleGradientBottom = React.createElement(
                Gradient,
                {Rotation = 90, Transparency = u51}
            ),
            TriangleGradientLeft = React.createElement(
                Gradient,
                {Rotation = 210, Transparency = u51}
            ),
            TriangleGradientRight = React.createElement(
                Gradient,
                {Rotation = 330, Transparency = u51}
            ),
            EdgeGradientHorizontal = React.createElement(
                Gradient,
                {Rotation = 0, Transparency = u32}
            ),
            EdgeGradientVertical = React.createElement(
                Gradient,
                {Rotation = 90, Transparency = u32}
            ),
        }
    )
end