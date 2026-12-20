-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.TopBar
-- Decompile time: 2.38 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local Localization = require(Parent.Localization)
local React = require(Parent.React)

require(Moments.Enums.MomentsFeedType)

local MomentsHeaderContainer = require(Moments.Components.MomentsHeader.MomentsHeaderContainer)
local FFlagMomentsCreateAvatarPosts = (require(Parent.SharedFlags)).FFlagMomentsCreateAvatarPosts
local useLocalization = Localization.Hooks.useLocalization
local u31 = {defaultTitle = "Feature.Moments.Label.MomentsExperienceName"}

return function(a1)
    -- Line: 40
    -- upvalues: useLocalization (val), u31 (val), React (val), MomentsHeaderContainer (val)
    -- upvalues: FFlagMomentsCreateAvatarPosts (val), FFlagMomentsSearchInterface (val)
    -- types: a1: table
    local v1 = useLocalization(u31)
    local createElement = React.createElement
    local v2 = {
        animateWithImmersiveChrome = true,
        layoutOrder = a1.layoutOrder,
        variant = if not a1.isBaseScreen then "close" else "base",
        showFtuxTooltip = a1.showFtuxTooltip,
        onFtuxTooltipDismissed = a1.onFtuxTooltipDismissed,
        onCreatePressed = a1.onCreatePressed,
        onCreateAvatarMomentPressed = if not FFlagMomentsCreateAvatarPosts then nil else a1.onCreateAvatarMomentPressed,
        onClose = a1.onClose,
        onNavigateToTrending = a1.onNavigateToTrending,
        onSearch = if not FFlagMomentsSearchInterface then nil else a1.onSearch,
        onNavigateToMyMoments = a1.onNavigateToMyMoments,
    }
    local title = a1.title or v1.defaultTitle
    v2.title = title
    v2.showTopScrim = a1.showTopScrim
    v2.showHamburger = a1.showHamburger
    v2.selectedFeedType = a1.selectedFeedType
    v2.onFeedTypeSelected = a1.onFeedTypeSelected

    return createElement(MomentsHeaderContainer, v2)
end