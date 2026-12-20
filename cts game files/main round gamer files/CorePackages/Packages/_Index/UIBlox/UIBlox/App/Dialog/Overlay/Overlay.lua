-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Overlay.Overlay
-- Decompile time: 3.03 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Core = Parent.Core
local useStyle = require(Core.Style.useStyle)
local ReactOtter = require(Parent_2.ReactOtter)
local u17 = {dampingRatio = 1, frequency = 3}
local u18 = {
    top = 270,
    topRight = 305,
    right = 0,
    bottomRight = 45,
    bottom = 90,
    bottomLeft = 135,
    left = 180,
    topLeft = 225,
}

return function(a1)
    -- Line: 48
    -- upvalues: useStyle (val), ReactOtter (val), React (val), u17 (val), u18 (val)
    -- types: a1: table
    local Theme = useStyle().Theme
    local v1 = if not a1.showGradient then 1 else 0
    local v2, u12 = ReactOtter.useAnimatedBinding(v1)
    local useEffect = React.useEffect
    local v3 = {a1.showGradient}

    useEffect(
        function() -- Line: 55; upvalues: a1 (val), u12 (val), ReactOtter (upval), u17 (upval)
            if a1.showGradient == false then
                u12(ReactOtter.spring(1, u17))
                return
            end

            u12(ReactOtter.spring(0, u17))
        end,
        v3
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Size = UDim2.fromScale(1, 1),
            ZIndex = a1.ZIndex,
        },
        {
            Overlay = React.createElement(
                "Frame",
                {
                    ZIndex = 1,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = Theme.Overlay.Color,
                    BackgroundTransparency = Theme.Overlay.Transparency,
                }
            ),
            Gradient = React.createElement(
                "Frame",
                {ZIndex = 2, Size = UDim2.fromScale(1, 1), BackgroundTransparency = v2},
                {
                    UIGradient = React.createElement(
                        "UIGradient",
                        {
                            Rotation = u18[a1.gradientDirection],
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)),
                                (ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))),
                            }),
                            Transparency = NumberSequence.new({
                                NumberSequenceKeypoint.new(0, 0),
                                (NumberSequenceKeypoint.new(1, 0.89)),
                            }),
                        }
                    ),
                }
            ),
        }
    )
end