-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.PopoverShadow
-- Decompile time: 2.65 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local SHADOW_IMAGE = Constants.SHADOW_IMAGE
local PLUGIN_SHADOW_SIZE = if not Flags.FoundationPluginShadowSize then
    Constants.SHADOW_SIZE
else
    Constants.PLUGIN_SHADOW_SIZE

return function(a1)
    -- Line: 25
    -- upvalues: useTokens (val), Flags (val), React (val), View (val), PLUGIN_SHADOW_SIZE (val), Image (val)
    -- upvalues: SHADOW_IMAGE (val)
    -- types: a1: table
    local v1 = useTokens()

    if Flags.FoundationPluginShadowSize then
        return (React.createElement(
            View,
            {
                Transparency = 1,
                Size = a1.contentSize:map(function(a1)
                    -- Line: 32
                    -- upvalues: PLUGIN_SHADOW_SIZE (upval)
                    -- types: a1: userdata
                    return a1 + UDim2.fromOffset(PLUGIN_SHADOW_SIZE, PLUGIN_SHADOW_SIZE)
                end),
                Position = a1.position,
                ZIndex = a1.ZIndex,
                tag = {[a1.radiusTag] = true},
                testId = a1.testId,
            },
            React.createElement(
                "UIShadow",
                {
                    Transparency = 0.92,
                    ZIndex = -1,
                    Offset = UDim2.fromOffset(0, 2),
                    BlurRadius = UDim.new(0, 4),
                    Color = v1.Color.Extended.Black.Black_100.Color3,
                    Spread = UDim2.fromOffset(-1, -1),
                }
            )
        ))
    end

    return (React.createElement(
        Image,
        {
            AnchorPoint = a1.AnchorPoint,
            Image = SHADOW_IMAGE,
            Size = a1.contentSize:map(function(a1) -- Line: 57; upvalues: PLUGIN_SHADOW_SIZE (upval); types: a1: userdata
                return a1 + UDim2.fromOffset(PLUGIN_SHADOW_SIZE, PLUGIN_SHADOW_SIZE)
            end),
            Position = a1.position,
            ZIndex = a1.ZIndex,
            slice = {
                center = Rect.new(PLUGIN_SHADOW_SIZE, PLUGIN_SHADOW_SIZE, PLUGIN_SHADOW_SIZE + 1, PLUGIN_SHADOW_SIZE + 1),
            },
            imageStyle = v1.Color.Extended.Black.Black_20,
            testId = a1.testId,
        }
    ))
end