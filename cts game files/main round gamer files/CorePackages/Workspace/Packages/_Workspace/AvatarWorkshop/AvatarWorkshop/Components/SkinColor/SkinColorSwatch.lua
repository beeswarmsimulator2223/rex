-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SkinColor.SkinColorSwatch
-- Decompile time: 1.61 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local TileShape = require(AvatarWorkshop.Constants.TileShape)

return function(a1)
    -- Line: 17
    -- upvalues: useTokens (val), React (val), Foundation (val), TileShape (val), StateLayerAffordance (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "radius-circle",
            Size = UDim2.new(1, 0, 0, TileShape.MAX_THUMBNAIL_HEIGHT),
            aspectRatio = {
                AspectRatio = 1,
                AspectType = Enum.AspectType.FitWithinMaxSize,
                DominantAxis = Enum.DominantAxis.Width,
            },
        },
        {
            Color = React.createElement(
                Foundation.View,
                {
                    tag = "size-full radius-circle",
                    backgroundStyle = {Transparency = 0, Color3 = a1.color},
                    stroke = if not a1.isSelected then
                        nil
                    else
                        {
                            Thickness = 4,
                            Color = (useTokens()).Color.Extended.White.White_100.Color3,
                            BorderStrokePosition = Enum.BorderStrokePosition.Inner,
                        },
                    stateLayer = {affordance = StateLayerAffordance.None},
                    onActivated = a1.onActivated,
                }
            ),
        }
    )
end