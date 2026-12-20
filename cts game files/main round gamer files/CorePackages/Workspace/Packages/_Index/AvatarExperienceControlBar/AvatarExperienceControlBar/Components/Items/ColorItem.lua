-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.Items.ColorItem
-- Decompile time: 2.07 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ColorGradientCircle = require(Parent.AvatarExperienceCommon).Components.ColorGradientCircle
local useSemanticTokens = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)
local useHoverBinding = require(AvatarExperienceControlBar.Hooks.useHoverBinding)
local u25 = {affordance = Foundation.Enums.StateLayerAffordance.None}

local function getHoverTransparency(a1) -- Line: 17
    if a1 then
        return 0
    end

    return 0.2
end

return React.forwardRef(function(a1, a2)
    -- Line: 32
    -- upvalues: useSemanticTokens (val), useHoverBinding (val), React (val), Foundation (val), u25 (val)
    -- upvalues: getHoverTransparency (val), ColorGradientCircle (val)
    -- types: a1: table
    local u3 = useSemanticTokens()
    local v1, v2 = useHoverBinding()
    local size = if not a1.size then u3.defaultIconContainerSize else a1.size
    local colorSize = if not a1.colorSize then size else a1.colorSize

    return React.createElement(
        Foundation.View,
        {
            ref = a2,
            LayoutOrder = a1.LayoutOrder,
            stateLayer = u25,
            onStateChanged = if not a1.disabled then v2 else nil,
            onActivated = a1.onActivated,
            AutomaticSize = Enum.AutomaticSize.XY,
            disabled = a1.disabled,
            selection = {Selectable = a1.Selectable or false},
        },
        {
            HoverHandler = React.createElement(
                Foundation.View,
                {
                    tag = "padding-small radius-circle clip auto-xy",
                    Size = UDim2.fromOffset(size, size),
                    GroupTransparency = v1:map(getHoverTransparency),
                    backgroundStyle = v1:map(function(a1_2) -- Line: 51; upvalues: u3 (val), a1 (val)
                        if a1_2 then
                            return u3.hoverIconBackgroundStyle
                        end

                        if a1.isActive then
                            return u3.activeIconBackgroundStyle
                        end

                        return {Transparency = 1, Color3 = u3.hoverIconBackgroundStyle.Color3}
                    end),
                },
                {
                    ColorGradientCircle = React.createElement(
                        ColorGradientCircle,
                        {
                            Colors = a1.colors,
                            Size = UDim2.fromOffset(colorSize, colorSize),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                        }
                    ),
                }
            ),
        }
    )
end)