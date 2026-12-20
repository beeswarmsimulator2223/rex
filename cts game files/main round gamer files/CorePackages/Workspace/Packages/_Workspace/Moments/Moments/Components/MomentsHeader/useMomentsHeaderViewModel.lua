-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentsHeader.useMomentsHeaderViewModel
-- Decompile time: 12.03 ms

local Players = game:GetService("Players")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local AppComposition = require(Parent.AppComposition)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local useCompositionLayout = AppComposition.useCompositionLayout
local useTokens = Foundation.Hooks.useTokens
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useStatusBarHeight = MomentsCommon.Hooks.useStatusBarHeight
local useIsTvRemoteDevice = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local useSetDrawerVisible = require(Parent.Drawer).Hooks.useSetDrawerVisible
local useLocalization = Localization.Hooks.useLocalization
local FFlagMomentsCreateAvatarPosts = require(Parent.SharedFlags).FFlagMomentsCreateAvatarPosts
local GetFFlagMomentsAndroidTvEnabled = require(Moments.Flags.GetFFlagMomentsAndroidTvEnabled)
local FFlagMomentsFixFeedForDeviceSafeInsets = require(Moments.Flags.FFlagMomentsFixFeedForDeviceSafeInsets)
local FFlagMomentsFollowingFeed = require(Moments.Flags.FFlagMomentsFollowingFeed)
local shouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local MomentsFeedType = require(Moments.Enums.MomentsFeedType)

require(script.Parent.MomentsHeaderView)

local useTrendingFeedLabel = require(Moments.Hooks.useTrendingFeedLabel)
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local u85 = {
    title = "Feature.Moments.Tooltip.ShareFirstMomentTitle",
    text = "Feature.Moments.Tooltip.ShareFirstMomentBody",
}
local u86 = {following = "Feature.Moments.Label.FeedFollowing"}

local function noop() -- Line: 70
end

local function getAnalyticsFields() -- Line: 72; upvalues: Players (val)
    return {
        identifier = "create_moment",
        userId = tostring(if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId),
        timestamp = tostring((os.time())),
    }
end

return function(a1, a2, a3)
    -- Line: 81
    -- upvalues: useTokens (val), useDeviceInsets (val), useSetDrawerVisible (val), useIsTvRemoteDevice (val)
    -- upvalues: useCompositionLayout (val), useStatusBarHeight (val), useLocalization (val), u85 (val)
    -- upvalues: FFlagMomentsFollowingFeed (val), u86 (val), useTrendingFeedLabel (val), MomentsFeedType (val)
    -- upvalues: noop (val), React (val), fireAnalyticsEvent (val), EventNames (val), Players (val)
    -- upvalues: FFlagMomentsFixFeedForDeviceSafeInsets (val), shouldUseDeviceSafeInsets (val)
    -- upvalues: FFlagMomentsCreateAvatarPosts (val), FFlagMomentsSearchInterface (val)
    -- upvalues: GetFFlagMomentsAndroidTvEnabled (val)
    -- types: a1: table, a2: boolean, a3: boolean
    local v1 = useTokens()
    local v2 = useDeviceInsets()
    local u8 = useSetDrawerVisible()
    local v3 = useIsTvRemoteDevice()
    local v4 = useCompositionLayout()
    local v5 = useStatusBarHeight()
    local Size_1400 = v1.Size.Size_1400
    local u19 = a1.showFtuxTooltip == true
    local v6 = useLocalization(u85)
    local title = v6.title
    local text = v6.text
    local v7 = nil
    local v8 = false
    local Size_200 = 0

    if FFlagMomentsFollowingFeed then
        local v9 = useLocalization(u86)
        local v10 = useTrendingFeedLabel()
        local onFeedTypeSelected = a1.onFeedTypeSelected

        if onFeedTypeSelected ~= nil then
            local selectedFeedType = a1.selectedFeedType or MomentsFeedType.Trending
            v7 = {
                {
                    id = MomentsFeedType.Trending,
                    text = v10,
                    isChecked = selectedFeedType == MomentsFeedType.Trending,
                    onActivated = function() -- Line: 109; upvalues: onFeedTypeSelected (val), MomentsFeedType (upval)
                        onFeedTypeSelected(MomentsFeedType.Trending)
                    end,
                },
                {
                    id = MomentsFeedType.Following,
                    text = v9.following,
                    isChecked = selectedFeedType == MomentsFeedType.Following,
                    onActivated = function() -- Line: 117; upvalues: onFeedTypeSelected (val), MomentsFeedType (upval)
                        onFeedTypeSelected(MomentsFeedType.Following)
                    end,
                },
            }
            v8 = true

            if a1.variant == "base" then
                Size_200 = v1.Size.Size_200
            end
        end
    end

    local onFtuxTooltipDismissed = a1.onFtuxTooltipDismissed

    if not onFtuxTooltipDismissed then
        onFtuxTooltipDismissed = noop
    end

    local onCreatePressed = a1.onCreatePressed

    if not onCreatePressed then
        onCreatePressed = noop
    end

    local v11 = {u19}
    React.useEffect(
        function() -- Line: 134; upvalues: u19 (val), fireAnalyticsEvent (upval), EventNames (upval), Players (upval)
            if u19 then
                fireAnalyticsEvent(
                    EventNames.FTUXTooltipImpression,
                    {
                        identifier = "create_moment",
                        userId = tostring(if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId),
                        timestamp = tostring((os.time())),
                    }
                )
            end
        end,
        v11
    )

    v11 = {onFtuxTooltipDismissed}
    local u110 = React.useCallback(
        function()
            -- Line: 140
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), Players (upval), onFtuxTooltipDismissed (val)
            fireAnalyticsEvent(
                EventNames.FTUXTooltipDismissed,
                {
                    identifier = "create_moment",
                    userId = tostring(if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId),
                    timestamp = tostring((os.time())),
                }
            )

            onFtuxTooltipDismissed()
        end,
        v11
    )
    local v12 = {u19, u110, onCreatePressed}
    local v13 = React.useCallback(
        function() -- Line: 145; upvalues: u19 (val), u110 (val), onCreatePressed (val)
            if u19 then
                u110()
            end

            onCreatePressed()
        end,
        v12
    )
    local v14 = {u8}
    v11 = React.useCallback(
        function() -- Line: 152; upvalues: u8 (val)
            u8(true)
        end,
        v14
    )
    local margin = v4.margin
    v14 = {left = UDim.new(0, (math.max(v2.left, margin)))}
    v14.right = UDim.new(0, (math.max(v2.right, margin - Size_200)))
    v14.top = UDim.new(0, v5)
    local v15 = v2.top + v1.Size.Size_2000 + v1.Size.Size_1600

    if v7 ~= nil then
        v15 = v15 + v1.Size.Size_800
    end

    local v16 = if not FFlagMomentsFixFeedForDeviceSafeInsets then
        nil
    else
        if not shouldUseDeviceSafeInsets then nil else -v2.top
    local v17 = {
        layoutOrder = if not a2 then a1.layoutOrder else nil,
        variant = a1.variant,
        showFtuxTooltip = u19,
        ftuxTooltipTitle = title,
        ftuxTooltipText = text,
        onCreateMomentButtonPressed = v13,
        onCreateAvatarMomentPressed = if not FFlagMomentsCreateAvatarPosts then nil else a1.onCreateAvatarMomentPressed,
        onFtuxTooltipClosed = u110,
        onHamburgerPressed = v11,
    }
    local onBack = a1.onBack or noop
    v17.onBack = onBack
    local onClose = a1.onClose or noop
    v17.onClose = onClose
    local onNavigateToTrending = a1.onNavigateToTrending or noop
    v17.onNavigateToTrending = onNavigateToTrending
    v17.onSearch = if not FFlagMomentsSearchInterface then nil else a1.onSearch
    local onNavigateToMyMoments = a1.onNavigateToMyMoments or noop
    v17.onNavigateToMyMoments = onNavigateToMyMoments
    v17.title = a1.title or ""
    v17.showTopScrim = a1.showTopScrim == true
    v17.showInteractiveButtons = not (GetFFlagMomentsAndroidTvEnabled() and v3)
    v17.showHamburger = a3
    v17.showCreateButton = a1.onCreatePressed ~= nil
    local v18 = false

    if a1.onNavigateToTrending ~= nil then
        v18 = a1.onNavigateToMyMoments ~= nil
    end

    v17.showNavigationMenu = v18
    v17.showMyMomentsButton = v8
    v17.headerHeight = Size_1400
    v17.headerPadding = v14
    v17.titleTextStyle = v1.Color.Content.Emphasis
    v17.scrimHeight = v15
    v17.scrimTopOffset = v16
    v17.feedTypeChips = v7

    return v17
end