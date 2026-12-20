-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.MomentsGridPage
-- Decompile time: 27.39 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local AppBlox = require(Parent.AppBlox)
local InputUi = require(Parent.InputUi)
local Navigation = require(Parent.Navigation)
local NavigationRodux = require(Parent.NavigationRodux)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local SharedFlags = require(Parent.SharedFlags)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useLocalization = Localization.Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Analytics = MomentsCommon.Analytics
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local EventNames = Analytics.EventNames
local makeProfileTileFields = require(ProfilePlatform.Analytics.makeProfileTileFields)
local MomentGridItem = require(script.Parent.MomentGridItem)
local MomentsCarouselMediaProvider = require(script.Parent.MomentsCarouselMediaProvider)

require(Parent.DataHydration.MomentsStoreTypes)

local Constants = require(ProfilePlatform.Common.Constants)
local Enums = require(ProfilePlatform.Common.Enums)
local ProfileModalView = require(ProfilePlatform.Components.ProfilePlatformViewAdaptor.ProfileModalView)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useUserMoments = require(ProfilePlatform.Hooks.useUserMoments)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useProfileCardWidth = require(ProfilePlatform.Hooks.useProfileCardWidth)
local useProfileCardWidth_2 = require(Parent.ProfilePlatformCommon).Hooks.useProfileCardWidth
local UserProfiles = require(Parent.UserProfiles)
local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local FullscreenPageWithSafeArea = AppBlox.FullscreenPageWithSafeArea
local ScrollingGridView = MomentsCommon.ScrollingGridView
local useNavigation = Navigation.useNavigation
local useNavigationFocus = Navigation.useNavigationFocus
local useStyle = UIBlox.Core.Style.useStyle
local useScreenSize = RobloxAppHooks.useScreenSize
local useStatusBarHeight = MomentsCommon.Hooks.useStatusBarHeight
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local getSafeAreaSize = InputUi.getSafeAreaSize
local FFlagProfilePlatformNewProfileHeader = SharedFlags.FFlagProfilePlatformNewProfileHeader
local FFlagSwitchProfileWidthHookToSocialCommon = SharedFlags.FFlagSwitchProfileWidthHookToSocialCommon
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local isPlayableVideoMoment = require(script.Parent.isPlayableVideoMoment)
local FFlagAXEnableProfileTab = SharedFlags.FFlagAXEnableProfileTab
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FFlagProfileMomentsFeedRootRoute = SharedFlags.FFlagProfileMomentsFeedRootRoute
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagProfileRenderAvatarMoments = SharedFlags.FFlagProfileRenderAvatarMoments
local FFlagProfileMomentSceneOutfitPoster = SharedFlags.FFlagProfileMomentSceneOutfitPoster
local FFlagProfileMomentsLoadFailureAnalytics = require(ProfilePlatform.Flags.FFlagProfileMomentsLoadFailureAnalytics)
local u163 = FFlagProfileMomentsFeedRootRoute

if u163 then
    u163 = FFlagEnableArgus

    if u163 then
        u163 = FFlagProfileRenderAvatarMoments
    end
end

local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local u175 = FFlagProfileMomentsFeedRootRoute or FFlagProfileRenderAvatarMoments
local View = Foundation.View
local IconButton = Foundation.IconButton
local ButtonSize = Foundation.Enums.ButtonSize
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens
local ChevronLargeLeft = IconName.ChevronLargeLeft
local u189 = table.freeze({})

return function()
    -- Line: 100
    -- upvalues: useNavigation (val), u175 (val), useDispatch (val), useStyle (val), useTokens (val)
    -- upvalues: useProfileFormFactor (val), Enums (val), FFlagAXEnableProfileTab (val), useProfileWrapperContext (val)
    -- upvalues: useScreenSize (val), useSelector (val), getSafeAreaSize (val), useStatusBarHeight (val)
    -- upvalues: FFlagProfilePlatformNewProfileHeader (val), FFlagSwitchProfileWidthHookToSocialCommon (val)
    -- upvalues: useProfileCardWidth_2 (val), useProfileCardWidth (val), Constants (val), React (val)
    -- upvalues: useUserProfilesFetch (val), UserProfiles (val), useUserMoments (val), useLocalization (val)
    -- upvalues: TextKeys (val), useAppPolicy (val), FFlagMomentsOptimisticProfilePending (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), FFlagProfileMomentsLoadFailureAnalytics (val)
    -- upvalues: makeProfileTileFields (val), u163 (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), MomentGridItem (val), View (val), IconButton (val)
    -- upvalues: ChevronLargeLeft (val), ButtonSize (val), UserTile (val), LayoutMode (val)
    -- upvalues: FFlagProfileMomentSceneOutfitPoster (val), isPlayableVideoMoment (val), useNavigationFocus (val)
    -- upvalues: Foundation (val), ScrollingGridView (val), MomentsCarouselMediaProvider (val), u189 (val)
    -- upvalues: ProfileModalView (val), FullscreenPageWithSafeArea (val)
    local v1
    local u1 = useNavigation()
    local u6 = nil

    if u175 then
        u6 = useDispatch()
    end

    local extraProps = u1.getParam("extraProps")
    local Theme = useStyle().Theme
    local u15 = useTokens()
    local v2 = useProfileFormFactor().formFactor == Enums.ProfileFormFactor.Wide
    local v3 = if not FFlagAXEnableProfileTab then nil else useProfileWrapperContext()
    local v4 = if not FFlagAXEnableProfileTab then nil else v3.forceFullView == true
    local v5 = getSafeAreaSize(
        useScreenSize(),
        (useSelector(function(a1) -- Line: 123
            return a1.GlobalGuiInset
        end))
    )
    local v6 = useStatusBarHeight()
    local v7 = if not FFlagProfilePlatformNewProfileHeader then
        math.min(v5.X.Offset, Constants.MAXIMUM_CONTAINER_WIDTH)
    else
        if not FFlagSwitchProfileWidthHookToSocialCommon then
            useProfileCardWidth(v2)
        else
            useProfileCardWidth_2()
    local profileId = if not extraProps then nil else extraProps.profileId
    local v8 = {profileId}
    local v9 = useUserProfilesFetch({
        userIds = React.useMemo(
            function() -- Line: 136; upvalues: profileId (val)
                if profileId ~= nil then
                    return {profileId}
                end

                return {}
            end,
            v8
        ),
        query = UserProfiles.Queries.userProfilesCombinedNameUsernameAndIsVerifiedByUserIds,
    })
    v8 = if v9.data == nil then
        nil
    else
        if profileId == nil then
            nil
        else
            UserProfiles.Selectors.getCombinedNameFromId(v9.data, profileId)
    local v10 = if v9.data == nil then
        nil
    else
        if profileId == nil then
            nil
        else
            UserProfiles.Selectors.getUsernameFromId(v9.data, profileId)
    local u106 = useUserMoments(profileId)
    local moments = u106.moments
    local hasMore = u106.hasMore
    local loadMore = u106.loadMore
    local v11 = useLocalization({feedEndTitle = TextKeys.MomentsFeedEndTitle})
    local v12 = useAppPolicy(function(a1) -- Line: 156
        return a1.getEnableContinuousLoad()
    end)
    local u121, u122 = React.useState(nil)
    local u129 = nil

    if FFlagMomentsOptimisticProfilePending then
        u129 = React.useRef(nil)
    end

    local u133 = React.useRef(false)
    local v13 = {moments, profileId}

    React.useEffect(
        function()
            -- Line: 167
            -- upvalues: u133 (val), moments (val), profileId (val), fireAnalyticsEvent (upval), EventNames (upval)
            if not u133.current and #moments > 0 and profileId ~= nil then
                u133.current = true
                fireAnalyticsEvent(
                    EventNames.ProfileScreenImpression,
                    {userId = profileId, momentsCount = tostring(#moments)}
                )
            end
        end,
        v13
    )

    local useEffect_2 = React.useEffect
    v13 = {u106.hasFailed, profileId}

    useEffect_2(
        function()
            -- Line: 177
            -- upvalues: FFlagProfileMomentsLoadFailureAnalytics (upval), u106 (val), profileId (val)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
            if not FFlagProfileMomentsLoadFailureAnalytics and u106.hasFailed and profileId ~= nil then
                fireAnalyticsEvent(
                    EventNames.ProfileLoadFailed,
                    {userId = profileId}
                )
            end
        end,
        v13
    )

    local useCallback = React.useCallback
    v13 = {u1.goBack}
    local v14 = useCallback(
        function() -- Line: 185; upvalues: u1 (val)
            u1.goBack()
        end,
        v13
    )
    local v15 = {u1, u6, profileId, moments}
    local u189_2 = React.useCallback(
        function(a1)
            -- Line: 189
            -- upvalues: moments (val), profileId (val), makeProfileTileFields (upval), fireAnalyticsEvent (upval)
            -- upvalues: EventNames (upval), FFlagMomentsOptimisticProfilePending (upval), u129 (ref), u175 (upval)
            -- upvalues: u163 (upval), AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
            -- upvalues: u6 (ref), NavigateDown (upval), u1 (val), Enums (upval)
            -- types: a1: number
            local v1
            local v2 = moments[a1]

            if v2 and profileId then
                v1 = makeProfileTileFields.makeProfileTileInteractionFields(v2, profileId, "grid", a1)

                if v1 then
                    fireAnalyticsEvent(EventNames.ProfileMomentSelected, v1)
                end
            end

            v1 = {}
            v1.targetUserId = tonumber(profileId) or 0
            v1.initialIndex = a1
            v1.initialMomentId = if not FFlagMomentsOptimisticProfilePending then
                nil
            else
                if v2 == nil then nil else v2.momentId

            if FFlagMomentsOptimisticProfilePending and u129 ~= nil and u129.current ~= nil then
                u129.current.release()
            end

            if not u175 then
                u1.navigate(
                    Enums.Screens.MomentsFeed,
                    {extraProps = v1}
                )
                return
            end

            local v3 = {}
            local MomentsImmersive = if not u163 then
                AppPage.ProfileMomentsFeed
            else
                AppPage.MomentsImmersive
            v3.name = MomentsImmersive
            v3.extraProps = v1

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v3))
                return
            end

            u6(NavigateDown(v3))
        end,
        v15
    )
    local v16 = {u189_2, u121, profileId}
    v13 = React.useCallback(
        function(a1, a2)
            -- Line: 223
            -- upvalues: React (upval), MomentGridItem (upval), u121 (val), profileId (val), u189_2 (val), u122 (val)
            -- types: a2: number
            return React.createElement(
                MomentGridItem,
                {
                    moment = a1,
                    isActive = u121 == a2,
                    userId = profileId,
                    index = a2,
                    onActivated = function() -- Line: 229; upvalues: u189_2 (upval), a2 (val)
                        u189_2(a2)
                    end,
                    onHoverChanged = function(a1) -- Line: 232; upvalues: u122 (upval), a2 (val); types: a1: boolean
                        u122(function(a1_2) -- Line: 233; upvalues: a1 (val), a2 (upval); types: a1_2: number?
                            if a1 then
                                return a2
                            end

                            if a1_2 == a2 then
                                return nil
                            end

                            return a1_2
                        end)
                    end,
                }
            )
        end,
        v16
    )
    v15 = React.useCallback(
        function() -- Line: 245; upvalues: React (upval), View (upval)
            return React.createElement(
                View,
                {tag = "col align-x-center align-y-center grow size-full"}
            )
        end,
        {}
    )
    v16 = if v10 == nil then nil else if v10 == "" then nil else ("@%*"):format(v10)
    local createElement = React.createElement
    local v17 = {
        tag = "row align-x-left align-y-center gap-small",
        Size = UDim2.new(1, 0, 0, 56),
        padding = {
            left = UDim.new(0, u15.Padding.Large),
            right = UDim.new(0, u15.Padding.Large),
        },
    }
    local v18 = {
        BackButton = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                icon = ChevronLargeLeft,
                size = ButtonSize.Medium,
                onActivated = v14,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v19 = {LayoutOrder = 2, tag = "grow", Size = UDim2.new(0, 0, 1, 0)}
    local v20 = {
        UserTile = React.createElement(
            UserTile,
            {
                userId = profileId or "",
                title = v8,
                subtitle = v16,
                layoutMode = LayoutMode.wide,
                avatarSize = UDim2.fromOffset(40, 40),
                titleStyle = u15.Typography.HeadingSmall,
                subtitleStyle = u15.Typography.BodyMedium,
                isTitleLoading = v8 == nil,
                isSubtitleLoading = v10 == nil,
            }
        ),
    }
    v18.User = createElement_3(View, v19, v20)
    local u326 = createElement(View, v17, v18)
    v18 = {moments}
    local v21 = React.useMemo(
        function()
            -- Line: 287
            -- upvalues: moments (val), FFlagProfileMomentSceneOutfitPoster (upval), isPlayableVideoMoment (upval)
            local v1 = nil
            local v2 = nil

            for i, j in moments, v1, v2 do
                if if not FFlagProfileMomentSceneOutfitPoster then
                    j.metadata.captureType == Enum.CaptureType.Video
                else
                    isPlayableVideoMoment(j) then
                    return true
                end
            end

            return false
        end,
        v18
    )
    v17 = useNavigationFocus()
    v18 = if u121 == nil then nil else moments[u121]

    if not FFlagProfileMomentSceneOutfitPoster then
        v1 = false

        if v18 ~= nil then
            v1 = false

            if v18.metadata.captureType == Enum.CaptureType.Video then
                v1 = v17
            end
        end
    else
        v1 = false

        if v18 ~= nil then
            v1 = isPlayableVideoMoment(v18) and v17
        end
    end

    local v22 = if not (#moments > 0) then
        nil
    else
        React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy padding-large text-body-medium text-align-x-center content-muted",
                Text = v11.feedEndTitle,
            }
        )
    local createElement_6 = React.createElement
    local v23 = {
        tag = "grow size-full-0",
        padding = {
            left = UDim.new(0, u15.Padding.Large),
            right = UDim.new(0, u15.Padding.Large),
            top = UDim.new(0, u15.Padding.Large),
            bottom = UDim.new(0, u15.Padding.Large),
        },
    }
    local v24 = {
        ScrollingGridView = React.createElement(
            ScrollingGridView,
            {
                aspectRatio = 1.5,
                showMoreButtonText = "Show More",
                items = moments,
                itemConfig = {padding = 8, maxItemsPerRow = 3, minItemsPerPage = 9, minItemWidth = 100},
                renderItem = v13,
                renderEmptyState = v15,
                shouldShowShowMoreButton = hasMore,
                onShowMoreCallback = loadMore,
                enableInfiniteScroll = if not v12 then nil else true,
                footer = v22,
            }
        ),
    }
    v19 = createElement_6(View, v23, v24)
    local u512 = if not v21 then
        v19
    else
        React.createElement(
            MomentsCarouselMediaProvider,
            {
                moments = if not v1 then u189 else moments,
                activeIndex = u121 or 1,
                playbackActive = v1,
                handoffRef = if not FFlagMomentsOptimisticProfilePending then nil else u129,
            },
            {Grid = v19}
        )

    if FFlagAXEnableProfileTab and v4 then
        return (React.createElement(
            View,
            {
                tag = "col gap-medium size-full",
                backgroundStyle = {
                    Color3 = Theme.BackgroundDefault.Color,
                    Transparency = Theme.BackgroundDefault.Transparency,
                },
                padding = {top = UDim.new(0, v6 + u15.Padding.XLarge)},
            },
            {Header = u326, Grid = u512}
        ))
    end

    if not v2 then
        return (React.createElement(
            FullscreenPageWithSafeArea,
            {
                includeStatusBar = true,
                BackgroundColor3 = Theme.BackgroundDefault.Color,
                BackgroundTransparency = Theme.BackgroundDefault.Transparency,
            },
            {
                Content = React.createElement(
                    View,
                    {
                        tag = "col gap-medium size-full",
                        padding = {top = UDim.new(0, u15.Padding.XLarge)},
                    },
                    {Header = u326, Grid = u512}
                ),
            }
        ))
    end

    local u627 = 56 + u15.Padding.XLarge

    return (React.createElement(
        ProfileModalView,
        {
            topBarHeight = 56,
            viewWidth = v7,
            navigateBack = v14,
            renderTopBar = function() -- Line: 377; upvalues: React (upval), View (upval), u627 (val), u15 (val), u326 (val)
                return React.createElement(
                    View,
                    {
                        tag = "col",
                        Size = UDim2.new(1, 0, 0, u627),
                        padding = {top = UDim.new(0, u15.Padding.XLarge)},
                    },
                    {Header = u326}
                )
            end,
            renderContent = function() -- Line: 386; upvalues: React (upval), View (upval), u627 (val), u512 (val)
                return React.createElement(
                    View,
                    {tag = "col size-full", padding = {top = UDim.new(0, u627)}},
                    {Grid = u512}
                )
            end,
        }
    ))
end