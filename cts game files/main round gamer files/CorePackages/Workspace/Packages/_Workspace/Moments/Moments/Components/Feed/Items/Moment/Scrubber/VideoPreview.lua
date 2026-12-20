-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.Scrubber.VideoPreview
-- Decompile time: 4.94 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)

require(script.Parent.useVideoScrubPreview)

local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), getColorStyleWithTransparency (val), React (val), ReactOtter (val), View (val)
    -- upvalues: Skeleton (val), Radius (val)
    -- types: a1: table
    local u2 = useTokens()
    local preview = a1.preview
    local v1 = a1.animationRatio:map(function(a1) -- Line: 37; types: a1: number
        return 1 - a1
    end)
    local v2 = v1:map(function(a1)
        -- Line: 42
        -- upvalues: getColorStyleWithTransparency (upval), u2 (val)
        -- types: a1: number
        return getColorStyleWithTransparency(u2.Color.Shift.Shift_400, a1).Transparency
            or 0
    end)
    local v3, u17 = React.useState(preview.isLoading)
    local v4, u23 = ReactOtter.useAnimatedBinding(
        0,
        function() -- Line: 49; upvalues: u17 (val)
            u17(false)
        end
    )
    local useEffect = React.useEffect
    local v5 = {preview.isLoading}

    useEffect(
        function() -- Line: 53; upvalues: preview (val), u23 (val), ReactOtter (upval)
            if not preview.isLoading then
                u23(
                    ReactOtter.ease(
                        1,
                        {duration = 0.1, easingStyle = Enum.EasingStyle.Quad}
                    )
                )
            end
        end,
        v5
    )

    local v6 = v4:map(function(a1) -- Line: 64; types: a1: number
        return 1 - a1
    end)

    return React.createElement(
        View,
        {
            tag = "size-2800 radius-medium bg-shift-200",
            aspectRatio = {
                AspectRatio = 0.5625,
                AspectType = Enum.AspectType.FitWithinMaxSize,
                DominantAxis = Enum.DominantAxis.Width,
            },
            stroke = {
                Color = u2.Color.Shift.Shift_400.Color3,
                Transparency = v2,
                Thickness = u2.Stroke.Thick,
            },
            GroupTransparency = v1,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            FrameA = React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    ImageTransparency = v6,
                    ScaleType = Enum.ScaleType.Crop,
                    ImageContent = preview.contentA,
                    ZIndex = preview.frontIsA:map(function(a1) -- Line: 91; types: a1: boolean
                        if a1 then
                            return 2
                        end

                        return 1
                    end),
                    ref = preview.imageARef,
                }
            ),
            FrameB = React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    ImageTransparency = v6,
                    ScaleType = Enum.ScaleType.Crop,
                    ImageContent = preview.contentB,
                    ZIndex = preview.frontIsA:map(function(a1) -- Line: 102; types: a1: boolean
                        if a1 then
                            return 1
                        end

                        return 2
                    end),
                    ref = preview.imageBRef,
                }
            ),
            SkeletonOverlay = if not v3 then
                nil
            else
                React.createElement(
                    View,
                    {tag = "size-full", ZIndex = 3, GroupTransparency = v4},
                    {
                        Shimmer = React.createElement(
                            Skeleton,
                            {radius = Radius.Medium, Size = UDim2.fromScale(1, 1)}
                        ),
                    }
                ),
        }
    )
end)