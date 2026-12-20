-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Components.Items.ImageItem
-- Decompile time: 1.96 ms

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local usePulseAnimationBinding = require(Parent.AvatarExperienceCommon).Hooks.usePulseAnimationBinding
local useSemanticTokens = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)
local useHoverBinding = require(AvatarExperienceControlBar.Hooks.useHoverBinding)

return React.forwardRef(function(a1, a2)
    -- Line: 25
    -- upvalues: useSemanticTokens (val), useHoverBinding (val), React (val), usePulseAnimationBinding (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local u3 = useSemanticTokens()
    local v1, v2 = useHoverBinding()
    local v3 = React.useRef(nil)
    local size = if not a1.size then u3.defaultIconContainerSize else a1.size
    local v4 = usePulseAnimationBinding(a1.enableFocusAnimation)

    return React.createElement(
        Foundation.View,
        {
            tag = "auto-xy radius-circle",
            ref = a2,
            LayoutOrder = a1.LayoutOrder,
            stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
            onStateChanged = v2,
            onActivated = a1.onActivated,
            disabled = a1.disabled,
            Visible = a1.Visible,
        },
        {
            Thumbnail = React.createElement(
                Foundation.Image,
                {
                    tag = "radius-circle",
                    Image = a1.thumbnailUrl,
                    Size = UDim2.fromOffset(size, size),
                    backgroundStyle = v1:map(function(a1) -- Line: 49; upvalues: u3 (val)
                        if a1 then
                            return u3.hoverThumbnailBackgroundStyle
                        end

                        return u3.thumbnailBackgroundStyle
                    end),
                }
            ),
            Indicator = if a1.hideIndicator then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {
                        tag = "auto-xy position-bottom-right anchor-bottom-right bg-surface-300 radius-circle size-400-400",
                        ZIndex = 2,
                    },
                    {
                        IndicatorImage = React.createElement(
                            Foundation.Image,
                            {
                                Image = "icons/actions/truncationExpand_small",
                                tag = "radius-circle position-center-center anchor-center-center size-250-250",
                                imageStyle = u3.contentForegroundStyle,
                            }
                        ),
                    }
                ),
            UIStroke = if not a1.enableFocusAnimation then
                nil
            else
                React.createElement(
                    "UIStroke",
                    {
                        Color = u3.imageBorderFocusStyle,
                        Thickness = v4:map(function(a1) -- Line: 71
                            return a1.thickness
                        end),
                        Transparency = v4:map(function(a1) -- Line: 74
                            return a1.transparency
                        end),
                        ref = v3,
                    }
                ),
        }
    )
end)