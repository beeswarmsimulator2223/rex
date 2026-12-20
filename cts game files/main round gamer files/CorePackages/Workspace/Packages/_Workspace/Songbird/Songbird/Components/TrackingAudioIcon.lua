-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.TrackingAudioIcon
-- Decompile time: 4.03 ms

local Songbird = script:FindFirstAncestor("Songbird")
local Cryo = require(Songbird.Parent.Cryo)
local Foundation = require(Songbird.Parent.Foundation)
local React = require(Songbird.Parent.React)
local createNextOrder = (require(Songbird.Parent.ReactUtils)).createNextOrder
local MusicPlayingIcon = require(Songbird.Components.MusicPlayingIcon)
local u26 = {isMoving = true}

return function(a1)
    -- Line: 23
    -- upvalues: Cryo (val), u26 (val), createNextOrder (val), Foundation (val), React (val), MusicPlayingIcon (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u26, a1)
    local v2 = createNextOrder()
    local Size_900 = Foundation.Hooks.useTokens().Size.Size_900

    return React.createElement(
        Foundation.View,
        {Size = UDim2.fromOffset(Size_900, Size_900)},
        {
            BaseIcon = React.createElement(
                Foundation.Image,
                {
                    Image = "icons/common/musicTrackingBorder_medium",
                    Size = UDim2.fromOffset(Size_900, Size_900),
                    ZIndex = v2(),
                }
            ),
            CenterCover = React.createElement(
                Foundation.View,
                {
                    Transparency = 1,
                    Size = UDim2.fromOffset(Size_900 / 2, Size_900 / 2),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    ZIndex = v2(),
                },
                {
                    Bars = React.createElement(
                        MusicPlayingIcon,
                        {
                            numAnimatedBars = 4,
                            heightRange = NumberRange.new(0.25, 0.9),
                            zIndex = v2(),
                            isMoving = v1.isMoving,
                        }
                    ),
                }
            ),
        }
    )
end