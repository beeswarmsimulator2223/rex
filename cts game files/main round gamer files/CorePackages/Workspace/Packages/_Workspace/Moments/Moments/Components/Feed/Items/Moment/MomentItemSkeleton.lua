-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.MomentItemSkeleton
-- Decompile time: 8.81 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local AppComposition = require(Parent.AppComposition)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local useCompositionLayout = AppComposition.useCompositionLayout
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local useTokens = Foundation.Hooks.useTokens
local FormFactor = MomentsCommon.Enums.FormFactor
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local momentLayout = require(script.Parent.momentLayout)
local MomentOverlayInsetContext = require(script.Parent.MomentOverlayInsetContext)
local MomentPushedFeedSafeAreaContext = require(script.Parent.MomentPushedFeedSafeAreaContext)
local FFlagMomentsFeedAboveNavBar = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)

return function(a1)
    -- Line: 55
    -- upvalues: useTokens (val), useFormFactor (val), useCompositionLayout (val), useDeviceInsets (val)
    -- upvalues: FormFactor (val), React (val), MomentPushedFeedSafeAreaContext (val), MomentOverlayInsetContext (val)
    -- upvalues: FFlagMomentsHideNavBarOnScroll (val), FFlagMomentsFeedAboveNavBar (val), View (val), Skeleton (val)
    -- upvalues: Radius (val), momentLayout (val), GradientBackdrop (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useFormFactor()
    local v3 = useCompositionLayout()
    local v4 = useDeviceInsets()
    local v5 = v2 == FormFactor.Wide
    local margin = v3.margin
    local v6, u22 = React.useBinding(UDim2.fromScale(1, 0))
    local u27 = 2 * v1.Padding.XLarge
    local v7 = {u27}
    local v8 = React.useCallback(
        function(a1) -- Line: 66; upvalues: u22 (val), u27 (val); types: a1: userdata
            u22(UDim2.new(1, 0, 0, a1.AbsoluteSize.Y + u27))
        end,
        v7
    )
    local v9 = MomentPushedFeedSafeAreaContext.useMomentPushedFeedSafeArea()
    v7 = if v9 == nil then v4 else v9
    local v10 = MomentOverlayInsetContext.useMomentOverlayInset()
    local v11 = if not FFlagMomentsHideNavBarOnScroll then
        nil
    else
        MomentOverlayInsetContext.useMomentOverlayInsetRatio()
    local v12 = v10
    local v13 = v12 > 0

    if FFlagMomentsFeedAboveNavBar then
        v12 = 0
        v13 = v10 > 0
    end

    local v14 = math.max(v1.Padding.XLarge, if v7 == nil then 0 else v7.bottom)
    v14 = if not v13 then v14 + v12 else v1.Padding.Medium + v12
    local v15 = UDim.new(0, v14)

    if v11 ~= nil and v10 > 0 then
        v15 = MomentOverlayInsetContext.mapSlidingInsetPadding(v11, v10, v1.Padding.Medium)
    end

    local v16 = {
        CreatorRow = React.createElement(
            View,
            {LayoutOrder = 1, tag = "row align-x-left align-y-center gap-small auto-xy"},
            {
                Avatar = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 1,
                        radius = Radius.Circle,
                        Size = UDim2.fromOffset(momentLayout.AVATAR_SIZE, momentLayout.AVATAR_SIZE),
                    }
                ),
                Username = React.createElement(
                    Skeleton,
                    {
                        LayoutOrder = 2,
                        radius = Radius.Medium,
                        Size = UDim2.fromOffset(momentLayout.USERNAME_SHIMMER.X, momentLayout.USERNAME_SHIMMER.Y),
                    }
                ),
            }
        ),
        Description = React.createElement(
            Skeleton,
            {
                LayoutOrder = 2,
                radius = Radius.Medium,
                Size = UDim2.fromOffset(if not v5 then 200 else 280, 14),
            }
        ),
        Experience = React.createElement(
            Skeleton,
            {
                LayoutOrder = 3,
                radius = Radius.Medium,
                Size = UDim2.fromOffset(v1.Size.Size_1000, v1.Size.Size_1000),
            }
        ),
    }
    local BOTTOM_UI_MAX_SIZE = momentLayout.BOTTOM_UI_MAX_SIZE

    return React.createElement(
        View,
        {tag = "size-full clip bg-surface-0", LayoutOrder = a1.layoutOrder},
        {
            Media = React.createElement(
                View,
                {tag = "size-full", ZIndex = 1},
                {
                    Shimmer = React.createElement(
                        Skeleton,
                        {Size = UDim2.fromScale(1, 1)}
                    ),
                }
            ),
            Overlay = React.createElement(
                View,
                {tag = "position-bottom-center anchor-bottom-center size-full-0 auto-y", ZIndex = 2},
                {
                    Backdrop = React.createElement(
                        GradientBackdrop,
                        {
                            rotation = 270,
                            color3 = v1.Color.Common.Scrim.Color3,
                            size = v6,
                        }
                    ),
                    InfoFrame = if v7 == nil then
                        React.createElement(
                            View,
                            {
                                tag = "col align-x-left align-y-bottom gap-medium position-bottom-center anchor-bottom-center size-full-0 auto-y",
                                testId = "--moments-moment-item-skeleton-info-frame",
                                ZIndex = 2,
                                padding = {
                                    top = UDim.new(0, v1.Padding.XLarge),
                                    left = UDim.new(0, margin),
                                    right = UDim.new(0, margin),
                                    bottom = v15,
                                },
                                sizeConstraint = {MaxSize = BOTTOM_UI_MAX_SIZE},
                                onAbsoluteSizeChanged = v8,
                            },
                            v16
                        )
                    else
                        React.createElement(
                            View,
                            {
                                tag = "col align-x-left align-y-bottom gap-medium position-bottom-center anchor-bottom-center size-full-0 auto-y",
                                testId = "--moments-moment-item-skeleton-info-frame",
                                ZIndex = 2,
                                padding = {
                                    top = UDim.new(0, v1.Padding.XLarge),
                                    left = UDim.new(0, (math.max(margin, v7.left))),
                                    right = UDim.new(0, (math.max(margin, v7.right))),
                                    bottom = v15,
                                },
                                sizeConstraint = {MaxSize = BOTTOM_UI_MAX_SIZE},
                                onAbsoluteSizeChanged = v8,
                            },
                            v16
                        ),
                }
            ),
        }
    )
end