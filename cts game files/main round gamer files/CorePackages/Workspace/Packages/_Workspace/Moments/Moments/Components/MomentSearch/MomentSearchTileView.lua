-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.MomentSearchTileView
-- Decompile time: 3.27 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local useTokens = Foundation.Hooks.useTokens
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop

return function(a1)
    -- Line: 36
    -- upvalues: useTokens (val), React (val), View (val), MomentsCommon (val), GradientBackdrop (val), Icon (val)
    -- upvalues: BuilderIcons (val), Foundation (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local White_100 = v1.Color.Extended.White.White_100
    local v2 = a1.reactionText ~= nil

    return React.createElement(
        View,
        {
            tag = "size-full radius-small clip",
            LayoutOrder = a1.LayoutOrder,
            onActivated = a1.onActivated,
            testId = ("--moments-search-tile-%*"):format(a1.id),
        },
        {
            Media = React.createElement(
                MomentsCommon.Media.MomentMediaTile,
                {isActive = false, mediaItem = a1.mediaItem}
            ),
            BottomGradient = if not v2 then
                nil
            else
                React.createElement(
                    GradientBackdrop,
                    {
                        rotation = -90,
                        startingTransparency = 0,
                        zIndex = 2,
                        anchorPoint = Vector2.new(0, 1),
                        color3 = v1.Color.Common.Scrim.Color3,
                        position = UDim2.fromScale(0, 1),
                        size = UDim2.fromScale(1, 0.5),
                    }
                ),
            Reactions = if not v2 then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "row align-y-center gap-xxsmall position-bottom-right anchor-bottom-right auto-xy padding-small",
                        ZIndex = 3,
                    },
                    {
                        Icon = React.createElement(
                            Icon,
                            {
                                LayoutOrder = 1,
                                name = BuilderIcons.Icon.ThumbUp,
                                variant = BuilderIcons.IconVariant.Filled,
                                size = Foundation.Enums.IconSize.XSmall,
                                style = White_100,
                            }
                        ),
                        Count = React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "auto-xy text-body-small",
                                Text = a1.reactionText,
                                textStyle = White_100,
                            }
                        ),
                    }
                ),
        }
    )
end