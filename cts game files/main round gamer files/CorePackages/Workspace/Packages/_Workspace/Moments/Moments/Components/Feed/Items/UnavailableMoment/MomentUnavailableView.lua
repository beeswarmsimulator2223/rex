-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.UnavailableMoment.MomentUnavailableView
-- Decompile time: 7.58 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local MomentOverlayInsetContext = require(Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local u43 = {title = "Feature.Moments.Label.MomentRemovedTitle", body = "Feature.Moments.Label.MomentRemovedBody"}
local u44 = {
    title = "Feature.Moments.Label.MomentUnavailable",
    body = "Feature.Moments.Label.MomentUnavailableDefault",
}
local u45 = {duration = 0.75, easingStyle = {0.37, 0, 0.63, 1}}

return function(a1)
    -- Line: 68
    -- upvalues: useTokens (val), useLocalization (val), u43 (val), u44 (val), React (val), ReactOtter (val), u45 (val)
    -- upvalues: View (val), Text (val), FFlagMomentsHideNavBarOnScroll (val), MomentOverlayInsetContext (val)
    -- upvalues: StateLayerAffordance (val), Icon (val), BuilderIcons (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization(if not a1.isModerated then u44 else u43)
    local animate = a1.animate
    local u15 = React.useRef(animate)
    local u19 = React.useRef(nil)
    local v3 = React.useCallback(
        function(a1) -- Line: 76; upvalues: u19 (val), u15 (val), ReactOtter (upval), u45 (upval); types: a1: number
            local current = u19.current

            if u15.current and current ~= nil then
                current(ReactOtter.ease(if not (a1 >= 0.5) then 1 else 0, u45))
            end
        end,
        {}
    )
    local v4, u30 = ReactOtter.useAnimatedBinding(0, v3)
    local v5 = {animate, u30}

    React.useEffect(
        function()
            -- Line: 84
            -- upvalues: u15 (val), animate (val), u19 (val), u30 (val), ReactOtter (upval), u45 (upval)
            u15.current = animate
            u19.current = u30

            if animate then
                u30(ReactOtter.ease(1, u45))
                return
            end

            u30(ReactOtter.instant(0))
        end,
        v5
    )

    local u41 = 8 / v1.Size.Size_1200
    local v6 = v4:map(function(a1) -- Line: 97; upvalues: u41 (val); types: a1: number
        return UDim2.fromScale(0.5, 0.5 + a1 * u41)
    end)
    local createElement = React.createElement
    local v7 = {
        tag = "size-full bg-surface-0",
        testId = "moments-unavailable-moment",
        LayoutOrder = a1.LayoutOrder,
    }
    local v8 = {
        Content = React.createElement(
            View,
            {tag = "col align-x-center align-y-center size-full padding-x-xlarge", ZIndex = 1},
            {
                TextBlock = React.createElement(
                    View,
                    {
                        tag = "col align-x-center gap-small size-full-0 auto-y",
                        sizeConstraint = {MaxSize = Vector2.new(420, (1 / 0))},
                    },
                    {
                        Title = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-center content-emphasis",
                                Text = v2.title,
                            }
                        ),
                        Body = React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-center content-default",
                                Text = v2.body,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v9 = {tag = "position-bottom-center anchor-bottom-center auto-xy", ZIndex = 2}
    local v10 = {}
    local v11 = if not FFlagMomentsHideNavBarOnScroll or a1.bottomInsetRatio == nil then
        UDim.new(0, (a1.bottomInset or 0) + v1.Padding.Small)
    else
        MomentOverlayInsetContext.mapSlidingInsetPadding(a1.bottomInsetRatio, a1.bottomInset or 0, v1.Padding.Small)
    v10.bottom = v11
    v9.padding = v10
    v8.NextAffordance = createElement_6(
        View,
        v9,
        {
            NextButton = React.createElement(
                View,
                {
                    tag = "size-1200 radius-circle",
                    testId = "moments-unavailable-next",
                    onActivated = a1.onNext,
                    stateLayer = {affordance = StateLayerAffordance.None},
                },
                {
                    Arrow = React.createElement(
                        Icon,
                        {
                            testId = "moments-unavailable-next-arrow",
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = v6,
                            name = BuilderIcons.Icon.DoubleChevronLargeDown,
                            size = IconSize.Large,
                            style = v1.Color.Content.Emphasis,
                        }
                    ),
                }
            ),
        }
    )

    return createElement(View, v7, v8)
end