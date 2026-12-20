-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.NavigationMenu
-- Decompile time: 4.16 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local FFlagMomentsFollowingFeed = require(Moments.Flags.FFlagMomentsFollowingFeed)
local useTrendingFeedLabel = require(Moments.Hooks.useTrendingFeedLabel)
local ThreeDotsHorizontal = BuilderIcons.Icon.ThreeDotsHorizontal
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useLocalization = Localization.Hooks.useLocalization
local useToggleState = MomentsCommon.Hooks.useToggleState
local u41 = {trending = "Feature.Moments.Label.FeedTrending", myMoments = "Feature.Moments.Label.FeedMyMoments"}

return function(a1)
    -- Line: 46
    -- upvalues: useLocalization (val), u41 (val), FFlagMomentsFollowingFeed (val), useTrendingFeedLabel (val)
    -- upvalues: useToggleState (val), React (val), IconButton (val), ThreeDotsHorizontal (val), ButtonVariant (val)
    -- upvalues: InputSize (val), Menu (val), Foundation (val)
    -- types: a1: table
    local u3 = useLocalization(u41)
    local trending = u3.trending

    if FFlagMomentsFollowingFeed then
        trending = useTrendingFeedLabel()
    end

    local u10 = useToggleState()
    local useCallback = React.useCallback
    local v1 = {u10.enabled, u10.enable, u10.disable}
    local v2 = useCallback(
        function() -- Line: 58; upvalues: u10 (val)
            if u10.enabled then
                u10.disable()
                return
            end

            u10.enable()
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {u10.disable, a1.onNavigateToTrending}
    local u26 = useCallback_2(
        function() -- Line: 66; upvalues: u10 (val), a1 (val)
            u10.disable()
            a1.onNavigateToTrending()
        end,
        v3
    )
    local useCallback_3 = React.useCallback
    local v4 = {u10.disable, a1.onNavigateToMyMoments}
    local u33 = useCallback_3(
        function() -- Line: 71; upvalues: u10 (val), a1 (val)
            u10.disable()
            a1.onNavigateToMyMoments()
        end,
        v4
    )
    local v5 = {u26, u33, u3, trending}
    v3 = React.useMemo(
        function() -- Line: 76; upvalues: trending (ref), u26 (val), u3 (val), u33 (val)
            return {
                {id = "trending", text = trending, onActivated = u26},
                {id = "myMoments", text = u3.myMoments, onActivated = u33},
            }
        end,
        v5
    )
    local createElement = React.createElement
    local v6 = {
        isCircular = true,
        Selectable = true,
        LayoutOrder = a1.layoutOrder,
        icon = ThreeDotsHorizontal,
        onActivated = v2,
    }
    local buttonVariant = a1.buttonVariant or ButtonVariant.OverMedia
    v6.variant = buttonVariant
    v6.size = InputSize.Medium
    v6.testId = a1.buttonTestId or "--moments-navigation-menu-button"

    return (React.createElement(
        Menu,
        {
            align = Foundation.Enums.PopoverAlign.End,
            isOpen = u10.enabled,
            items = v3,
            LayoutOrder = a1.layoutOrder,
            onPressedOutside = u10.disable,
            side = Foundation.Enums.PopoverSide.Bottom,
        },
        {MoreMenuButton = createElement(IconButton, v6)}
    ))
end