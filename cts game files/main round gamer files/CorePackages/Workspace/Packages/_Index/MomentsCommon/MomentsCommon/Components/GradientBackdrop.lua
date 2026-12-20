-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.GradientBackdrop
-- Decompile time: 1.88 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local getEasingNumberSequence = require(MomentsCommon.Utils.getEasingNumberSequence)
local useMemo = React.useMemo
local u21 = {endingTransparency = 1, startingTransparency = 0.4}
u21.anchorPoint = Vector2.new(0, 0)
u21.position = UDim2.fromScale(0, 0)

return function(a1)
    -- Line: 35
    -- upvalues: Cryo (val), u21 (val), useMemo (val), getEasingNumberSequence (val), React (val), View (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u21, a1)
    return React.createElement(
        View,
        {
            tag = "bg-contrast",
            AnchorPoint = u6.anchorPoint,
            cornerRadius = u6.cornerRadius,
            Position = u6.position,
            Size = u6.size,
            ZIndex = u6.zIndex or 1,
        },
        {
            UIGradient = React.createElement(
                "UIGradient",
                {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, u6.color3),
                        (ColorSequenceKeypoint.new(1, u6.color3)),
                    }),
                    Rotation = u6.rotation,
                    Transparency = useMemo(
                        function() -- Line: 38; upvalues: getEasingNumberSequence (upval), u6 (val)
                            return NumberSequence.new(getEasingNumberSequence(u6.startingTransparency, u6.endingTransparency, 15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut))
                        end,
                        {u6.startingTransparency, u6.endingTransparency}
                    ),
                }
            ),
        }
    )
end