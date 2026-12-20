-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingPage.FriendsLandingPage2
-- Decompile time: 30.72 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local Parent = FriendsLanding.Parent
local React = require(Parent.React)
local AppCommonLib = require(Parent.AppCommonLib)
local Roact = require(Parent.Roact)
local UIBlox = dependencies.UIBlox
local useNavigation = require(Parent.Navigation).useNavigation
local useDesignTokens = require(Parent.Style).useDesignTokens
local useTokens = require(Parent.Foundation).Hooks.useTokens
local useUiModeInfo = require(Parent.RobloxAppHooks).useUiModeInfo
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local UiMode = require(Parent.RobloxAppEnums).UiMode
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.PlayerContextualMenu)

local dependencyArray = require(Parent.RoactUtils).Hooks.dependencyArray
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local CollectionGrid = require(Parent.CollectionViews).CollectionGrid
local HorizontalPageMargin = UIBlox.App.Container.HorizontalPageMargin
local getPageMargin = UIBlox.App.Container.getPageMargin
local convertUserPresenceTypeToString = require(Parent.SocialCommon).Utils.convertUserPresenceTypeToString
local useFocusGuiObject = dependencies.useFocusGuiObject
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)
local FriendsLandingAnalytics = require(FriendsLanding.FriendsLandingAnalytics)
local RefreshScrollingFrame = dependencies.SocialLibraries.Components.RefreshScrollingFrame
local GridMetrics = UIBlox.App.Grid.GridMetrics
local EnumScreens = require(FriendsLanding.EnumScreens)
local filterStates = require(FriendsLanding.Friends.filterStates)
local ButtonClickEvents = require(FriendsLanding.FriendsLandingAnalytics.ButtonClickEvents)
local Constants = require(FriendsLanding.Common.Constants)
local useAnimatedScrollToSelection = require(Parent.RobloxAppHooks).useAnimatedScrollToSelection
local useSignalState = require(Parent.SignalsReact).useSignalState
local Display = require(Parent.Display)
local useFocusOnMount = require(Parent.FocusNavigationUtils).useFocusOnMount
local FilterByButton = require(FriendsLanding.Components.FilterByButton)
local FriendTile = require(FriendsLanding.Components.FriendTile)
local EmptyResultsView = require(FriendsLanding.Components.EmptyResultsView)
local NoFriendsView = require(FriendsLanding.Components.NoFriendsView)
local isFromConnectionsHub = require(FriendsLanding.Navigator.isFromConnectionsHub)
local TrustedFriendCandidatesHost = require(FriendsLanding.Components.TrustedFriendCandidatesHost)
local AmpApiProvider = require(Parent.AmpUpsell).AmpApiProvider
local AccessResponseEnum = require(Parent.AmpUpsell).AmpEnums.AccessResponseEnum
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UserList = require(Parent.UserList)
local UserListLayoutAdaptor = UserList.UserListLayoutAdaptor
local LayoutMode = UserList.Enums.LayoutMode

local function u178() -- Line: 67
end

local FFlagFixScalingOnFriendsLanding = require(FriendsLanding.Flags.FFlagFixScalingOnFriendsLanding)
local FFlagFriendsPageUserListCtaEnabled = require(FriendsLanding.Flags.FFlagFriendsPageUserListCtaEnabled)
local u192 = nil

if FFlagFriendsPageUserListCtaEnabled then
    u192 = require(FriendsLanding.Common.FriendsLandingCtaConfig)
end

local FFlagConnectionManagementChips = require(Parent.SharedFlags).FFlagConnectionManagementChips
local FFlagLogFriendsFilterPillType = require(FriendsLanding.Flags.FFlagLogFriendsFilterPillType)
local useThemeBackground = require(Parent.ThemeBackground).useThemeBackground
local FFlagFixFriendsListGapInConnectionsHub = require(FriendsLanding.Flags.FFlagFixFriendsListGapInConnectionsHub)
local FFlagFriendsPageAlwaysOpenPPV = require(Parent.SharedFlags).FFlagFriendsPageAlwaysOpenPPV
local FFlagFriendsPageUserListEnabled = require(Parent.SharedFlags).FFlagFriendsPageUserListEnabled
local u224 = if not require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled then
    nil
else
    {showInsignia = true}
local FFlagExtendScrollingFramesBySafeInsets = require(Parent.SharedFlags).FFlagExtendScrollingFramesBySafeInsets
local FStringIsUserInTcEligibleCountryAmpFeature = require(Parent.SharedFlags).FStringIsUserInTcEligibleCountryAmpFeature
local FStringCanAccessTrustedContactsAmpNameSpace = require(Parent.SharedFlags).FStringCanAccessTrustedContactsAmpNameSpace
local FFlagTrustedFriendCandidatesSection = require(Parent.SharedFlags).FFlagTrustedFriendCandidatesSection
local FFlagTrustedFriendCandidatesSectionIxpEnabled = require(FriendsLanding.Flags.FFlagTrustedFriendCandidatesSectionIxpEnabled)
local FFlagFriendsLandingRefreshKeepsFilter = require(Parent.SharedFlags).FFlagFriendsLandingRefreshKeepsFilter
local FFlagFriendsDeepLinkScrollToCandidates = require(Parent.SharedFlags).FFlagFriendsDeepLinkScrollToCandidates
local pageSections = require(FriendsLanding.Friends.pageSections)
local useScrollToTargetOnce = require(Parent.RobloxAppHooks).useScrollToTargetOnce
local Responsive = require(Parent.Responsive)
local u266 = {dampingRatio = 1, frequency = 2}

return function(a1)
    -- Line: 125
    -- upvalues: useLocalization (val), React (val), FriendsLandingContext (val), FriendsLandingAnalytics (val)
    -- upvalues: useNavigation (val), useDesignTokens (val), useUiModeInfo (val), FFlagFixScalingOnFriendsLanding (val)
    -- upvalues: useTokens (val), useFocusGuiObject (val), getPageMargin (val), useScreenSize (val), UiMode (val)
    -- upvalues: FocusNavigationUtils (val), InputHandlers (val), AppPage (val), ReactFocusNavigation (val)
    -- upvalues: FocusNavigationEventNameEnum (val), useTextSizeOffset (val), FFlagConnectionManagementChips (val)
    -- upvalues: AmpApiProvider (val), FStringIsUserInTcEligibleCountryAmpFeature (val)
    -- upvalues: FStringCanAccessTrustedContactsAmpNameSpace (val), AccessResponseEnum (val)
    -- upvalues: FFlagFriendsPageAlwaysOpenPPV (val), convertUserPresenceTypeToString (val), EnumScreens (val)
    -- upvalues: ButtonClickEvents (val), Constants (val), FriendTile (val), dependencyArray (val), u178 (val)
    -- upvalues: FFlagLogFriendsFilterPillType (val), FFlagTrustedFriendCandidatesSection (val)
    -- upvalues: FFlagTrustedFriendCandidatesSectionIxpEnabled (val), filterStates (val)
    -- upvalues: TrustedFriendCandidatesHost (val), FFlagFriendsLandingRefreshKeepsFilter (val), AppCommonLib (val)
    -- upvalues: GridMetrics (val), FFlagFriendsDeepLinkScrollToCandidates (val), useAnimatedScrollToSelection (val)
    -- upvalues: u266 (val), Responsive (val), useScrollToTargetOnce (val), FFlagExtendScrollingFramesBySafeInsets (val)
    -- upvalues: useSignalState (val), Display (val), isFromConnectionsHub (val), useThemeBackground (val)
    -- upvalues: FFlagFixFriendsListGapInConnectionsHub (val), useFocusOnMount (val)
    -- upvalues: FFlagFriendsPageUserListEnabled (val), Roact (val), HorizontalPageMargin (val)
    -- upvalues: RefreshScrollingFrame (val), FilterByButton (val), EmptyResultsView (val), NoFriendsView (val)
    -- upvalues: UserListLayoutAdaptor (val), LayoutMode (val), FFlagFriendsPageUserListCtaEnabled (val), u192 (ref)
    -- upvalues: u224 (val), CollectionGrid (val), pageSections (val), Button (val), ButtonType (val)
    -- types: a1: table
    local GridHorizontalSpacing, GridViewItemMetrics, u102, useMemo, v1, v2, v3, v4, v5, v6
    local u3 = useLocalization({
        pageError = "CommonUI.Messages.Response.PageError",
        successText = "Feature.Friends.Action.FriendRemoved",
        errorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
        friends = "CommonUI.Features.Label.Friends",
        showMore = "Feature.Friends.Action.ViewMore",
    })
    local u8 = React.useContext(FriendsLandingContext.Context)
    local u13 = React.useContext(FriendsLandingAnalytics.Context)
    local u15 = useNavigation()
    local v7 = useDesignTokens()
    local v8 = useUiModeInfo()
    local v9 = if not FFlagFixScalingOnFriendsLanding then nil else useTokens()
    local u25 = useFocusGuiObject()
    local v10 = getPageMargin(useScreenSize().X)
    local u36 = v8.uiMode == UiMode.TenFoot
    local v11 = FocusNavigationUtils.useLastInputMode() == "Cursor"
    local v12 = ReactFocusNavigation.useEventHandler(
        FocusNavigationEventNameEnum.Search,
        (InputHandlers.onRelease(function(a1) -- Line: 146; upvalues: u15 (val), AppPage (upval)
            a1:cancel()

            u15.navigate(
                AppPage.UserSearch,
                {shouldShowUserSearchLandingPage = true}
            )
        end))
    )
    local Size_1600 = if not u36 then v7.Size.Size_2000 else v7.Size.Size_1600
    local v13 = useTextSizeOffset()
    local u68 = Size_1600 + v13 * 3
    local u77 = nil
    local u78 = nil

    if FFlagConnectionManagementChips then
        local v14, v15 = React.useState(false)
        u77 = v14
        u78 = v15
    end

    React.useEffect(
        function()
            -- Line: 167
            -- upvalues: u13 (val), FFlagConnectionManagementChips (upval), AmpApiProvider (upval)
            -- upvalues: FStringIsUserInTcEligibleCountryAmpFeature (upval)
            -- upvalues: FStringCanAccessTrustedContactsAmpNameSpace (upval), AccessResponseEnum (upval), u78 (ref)
            u13:pageMountingTimeReport()

            if FFlagConnectionManagementChips
                and AmpApiProvider.upsellFeatureAccess(
                    FStringIsUserInTcEligibleCountryAmpFeature,
                    {},
                    FStringCanAccessTrustedContactsAmpNameSpace
                ).access
                    == AccessResponseEnum.Granted then
                u78(true)
            end
        end,
        {}
    )

    if not FFlagFriendsPageAlwaysOpenPPV then
        local useCallback = React.useCallback
        local v16 = {u8.openPlayerContextualMenu}
        u102 = useCallback(
            function(a1) -- Line: 179; upvalues: u8 (val), convertUserPresenceTypeToString (upval)
                return function()
                    -- Line: 180
                    -- upvalues: u8 (upval), a1 (val), convertUserPresenceTypeToString (upval)
                    u8.openPlayerContextualMenu({
                        subjectUserId = a1.id,
                        robloxFriendshipStatus = Enum.FriendStatus.Friend,
                        subjectPresence = {
                            locationString = a1.lastLocation,
                            locationPlaceId = a1.placeId,
                            locationRootPlaceId = a1.rootPlaceId,
                            locationUniverseId = a1.universeId,
                            status = convertUserPresenceTypeToString(a1.userPresenceType),
                        },
                    })
                end
            end,
            v16
        )
    else
        u102 = nil
    end

    local v17 = {u13, u102, u36}
    local u116 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 196
            -- upvalues: FFlagFriendsPageAlwaysOpenPPV (upval), u36 (val), u102 (val), u13 (val), EnumScreens (upval)
            -- upvalues: ButtonClickEvents (upval), u8 (val), Constants (upval)
            -- types: a2: number
            if not FFlagFriendsPageAlwaysOpenPPV and u36 and u102 then
                return u102(a3)()
            end

            u13:navigate(EnumScreens.ViewUserProfile)

            u13:buttonClick(
                ButtonClickEvents.PlayerTile,
                {subpage = "peekView", page = "playerProfile", friendId = a1, position = a2 - 1}
            )

            u8.openProfilePeekView(
                a1,
                {source = Constants.FriendsLandingPageSourceName}
            )
        end,
        v17
    )

    local function u117() -- Line: 218; upvalues: u13 (val)
        u13:pageLoadingTimeReport()
    end

    local useCallback_3 = React.useCallback
    local v18 = {a1.selectedItemIndex, u36, u116}
    v17 = useCallback_3(
        function(a1_2, a2)
            -- Line: 222
            -- upvalues: React (upval), FriendTile (upval), u116 (val), u117 (val), a1 (val), u25 (val)
            local createElement = React.createElement
            local v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), LayoutOrder = a2}
            local v2 = {}
            local createElement_2 = React.createElement
            local v3 = {
                user = a1_2,
                index = a2,
                openPlayerProfileHandle = u116,
                pageLoadingTimeReport = u117,
                selected = a2 == a1.selectedItemIndex,
                focusGuiObject = u25,
            }
            v2.tile = createElement_2(FriendTile, v3)

            return (createElement("Frame", v1, v2)), "FriendTile"
        end,
        v18
    )
    local v19 = React.useCallback(
        function(a1) -- Line: 245; upvalues: u68 (ref); types: a1: number
            return a1 + u68
        end,
        dependencyArray(u68, v13)
    )
    v18 = React.useCallback(
        function()
            -- Line: 249
            -- upvalues: u13 (val), ButtonClickEvents (upval), u15 (val), EnumScreens (upval), u178 (upval), a1 (val)
            u13:buttonClick(ButtonClickEvents.FriendFilterPill)

            u15.navigate(
                EnumScreens.FilterByModal,
                {onFewestInteractionsSelection = u178, friendCount = a1.totalFriendCount}
            )
        end,
        dependencyArray(u15, u13)
    )
    local v20 = if not FFlagConnectionManagementChips then
        nil
    else
        React.useCallback(
            function(a1)
                -- Line: 258
                -- upvalues: FFlagLogFriendsFilterPillType (upval), u13 (val), ButtonClickEvents (upval), u8 (val)
                -- types: a1: string
                if not FFlagLogFriendsFilterPillType then
                    u13:buttonClick(ButtonClickEvents.FriendFilterPill)
                else
                    u13:buttonClick(
                        ButtonClickEvents.FriendFilterPill,
                        {filter = a1}
                    )
                end

                u8.setFilterKeys(a1)
            end,
            dependencyArray(u13, u8.setFilterKeys)
        )

    if FFlagTrustedFriendCandidatesSection then
        useMemo = React.useMemo
        v2 = {u8.filter, a1.totalFriendCount, u77}
        v1 = useMemo(
            function() -- Line: 273; upvalues: u8 (val), filterStates (upval), a1 (val), u77 (ref)
                local v1 = false

                if u8.filter == filterStates.Trusted then
                    v1 = false

                    if 0 < (a1.totalFriendCount or 0) then
                        v1 = u77 == true
                    end
                end

                return v1
            end,
            v2
        )
    elseif not FFlagTrustedFriendCandidatesSectionIxpEnabled then
        v1 = nil
    else
        useMemo = React.useMemo
        v2 = {u8.filter, a1.totalFriendCount, u77}
        v1 = useMemo(
            function() -- Line: 273; upvalues: u8 (val), filterStates (upval), a1 (val), u77 (ref)
                local v1 = false

                if u8.filter == filterStates.Trusted then
                    v1 = false

                    if 0 < (a1.totalFriendCount or 0) then
                        v1 = u77 == true
                    end
                end

                return v1
            end,
            v2
        )
    end

    if FFlagTrustedFriendCandidatesSectionIxpEnabled then
        TrustedFriendCandidatesHost.useTrustedFriendCandidatesExposureLogging(v1)
    end

    local u202 = if not FFlagFriendsLandingRefreshKeepsFilter or not FFlagTrustedFriendCandidatesSection then
        nil
    else
        React.useMemo(
            function() -- Line: 286; upvalues: AppCommonLib (upval)
                return AppCommonLib.Signal.new()
            end,
            {}
        )
    v2 = React.useCallback(
        function()
            -- Line: 291
            -- upvalues: u13 (val), FFlagFriendsLandingRefreshKeepsFilter (upval), u202 (val), u8 (val)
            -- upvalues: filterStates (upval), u3 (val)
            u13:pageLoaded()

            if not FFlagFriendsLandingRefreshKeepsFilter then
                u8.setFilterKeys(filterStates.All)
            elseif u202 then
                u202:fire()
            end

            return u8.refreshPage({
                errorMessage = u3.pageError,
                onResolve = function() -- Line: 303; upvalues: u13 (upval)
                    u13:pageLoadedWithArgs()
                end,
            })
        end,
        dependencyArray(u8.refreshPage, u3, u13, u8.setFilterKeys, u202)
    )
    local v21 = React.useCallback(
        function()
            -- Line: 309
            -- upvalues: u13 (val), ButtonClickEvents (upval), EnumScreens (upval), u15 (val), AppPage (upval)
            u13:buttonClick(ButtonClickEvents.AddFriendsNoFriendsEmptyView)
            u13:navigate(EnumScreens.AddFriends)
            u15.navigate(AppPage.CoHubAddConnections)
        end,
        dependencyArray(u13, u15)
    )
    local v22 = a1.friends and #a1.friends or 0
    local v23 = a1.totalFriendCount or 0
    local v24 = v23 == 0
    local v25 = false

    if v22 == 0 then
        v25 = v23 > 0
    end

    local fetchMoreFriends = a1.fetchMoreFriends
        and not v24
            and not v25 and (not u8.filter or u8.filter == filterStates.All)
    local useCallback_9 = React.useCallback
    local v26 = {a1.fetchMoreFriends}
    local v27 = useCallback_9(
        function() -- Line: 324; upvalues: a1 (val)
            if a1.fetchMoreFriends then
                a1.fetchMoreFriends()
            end
        end,
        v26
    )
    local v28 = if not u36 then 12 else 24
    local u314, u315 = React.useState(100)

    if not u36 then
        GridViewItemMetrics = {
            minimumItemsPerRow = 2,
            minimumItemWidth = if not FFlagFixScalingOnFriendsLanding then 176 else 176 * v9.Config.UI.Scale,
        }
        GridHorizontalSpacing = 12
    else
        GridViewItemMetrics = v7.LuaApps.FriendsLanding.FriendsLandingPage.GridViewItemMetrics
        GridHorizontalSpacing = v7.LuaApps.FriendsLanding.FriendsLandingPage.GridHorizontalSpacing
    end

    local v29 = {GridViewItemMetrics}
    local u378 = React.useMemo(
        function() -- Line: 347; upvalues: GridMetrics (upval), GridViewItemMetrics (ref)
            return GridMetrics.makeCustomMetricsGetter(GridViewItemMetrics)
        end,
        v29
    )
    local v30 = {u378}
    local v31 = React.useMemo(
        function() -- Line: 351; upvalues: u378 (val), u314 (val), GridHorizontalSpacing (ref)
            return u378(u314, GridHorizontalSpacing)
        end,
        v30
    )
    v29 = React.useCallback(
        function(a1) -- Line: 355; upvalues: u315 (val); types: a1: userdata
            u315(a1.X)
        end,
        {}
    )
    v30 = if not FFlagFriendsDeepLinkScrollToCandidates then
        React.useRef({})
    else
        React.useRef(nil)
    local v32, v33, u419 = useAnimatedScrollToSelection(Enum.ScrollingDirection.Y, 0, v7.Size.Size_2000, v7.LuaApps.App.Page.ScrollAnimationConfig)
    local v34 = if not FFlagFriendsDeepLinkScrollToCandidates then nil else React.useRef(nil)

    if FFlagFriendsDeepLinkScrollToCandidates then
        v4 = {u419}
        local v35 = React.useCallback(
            function(a1, a2) -- Line: 371; upvalues: u419 (val), u266 (upval); types: a1: userdata, a2: userdata
                if u419 then
                    u419(a1, a2, u266)
                end
            end,
            v4
        )
        v3 = Responsive.usePreferredInput() == Responsive.Input.Directional
        v5 = {}
        local v36 = false

        if u8.initialSection ~= nil then
            v36 = not v3
        end

        v5.enabled = v36
        v5.ready = a1.initialFriendsLoading ~= true
        v5.scrollingFrameRef = v30
        v5.targetRef = v34
        v5.scrollTo = v35

        useScrollToTargetOnce(v5)
    end

    v3 = if not FFlagExtendScrollingFramesBySafeInsets then
        nil
    else
        useSignalState(Display.GetDisplayStore().getDeviceSafePadding)
    local bottom = if not FFlagExtendScrollingFramesBySafeInsets then 0 else v3.bottom
    v4 = isFromConnectionsHub(u15)
    v5 = useThemeBackground() ~= nil
    local v37 = -(if not FFlagFixFriendsListGapInConnectionsHub then Constants.TOP_BAR_HEIGHT else 0)
    local v38 = v37 + (if not FFlagExtendScrollingFramesBySafeInsets then 0 else v3.bottom)
    v37 = useFocusOnMount()

    if not FFlagFriendsPageUserListEnabled then
        v6 = nil
    else
        local v39 = {u117, u116}
        v6 = React.useCallback(
            function(a1, a2, a3) -- Line: 410; upvalues: React (upval), FriendTile (upval), u116 (val), u117 (val)
                return React.createElement(
                    FriendTile,
                    {
                        user = a2,
                        createRow = a1,
                        index = a3,
                        openPlayerProfileHandle = u116,
                        pageLoadingTimeReport = u117,
                    }
                )
            end,
            v39
        )
    end

    local createElement = React.createElement
    local v40 = {[Roact.Ref] = v12, ["Size"] = UDim2.new(1, 0, 1, 0)}
    v40.BackgroundColor3 = if not v4 then v7.LuaApps.App.Page.BackgroundColor else nil
    v40.BackgroundTransparency = if v4 then
        1
    else
        if not v5 then v7.LuaApps.App.Page.BackgroundTransparency else 1
    local v41 = {}
    local createElement_2 = React.createElement
    local v42 = {backgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v43 = {
        Padding = React.createElement(
            "UIPadding",
            {PaddingLeft = UDim.new(0, v10), PaddingRight = UDim.new(0, v10)}
        ),
    }
    local createElement_4 = React.createElement
    local v44 = {
        scrollingElementProps = {
            Size = UDim2.new(1, 0, 1, v38),
            BackgroundTransparency = 1,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = 0,
            CanvasSize = UDim2.new(1, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.XY,
            CanvasPosition = v32,
            [Roact.Event.SelectionChanged] = v33,
            ["Selectable"] = false,
        },
        [Roact.Ref] = v30,
        ["refresh"] = v2,
        ["usesBuilderIcon"] = true,
    }
    local v45 = {
        UISizeConstraint = if not FFlagFriendsPageUserListEnabled then
            nil
        else
            React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(640, (1 / 0))}
            ),
        layout = React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
            }
        ),
        pulldownSpacing = React.createElement(
            "Frame",
            {LayoutOrder = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 1)}
        )
            or nil,
        filterByButton = React.createElement(
            FilterByButton,
            {
                layoutOrder = 2,
                analytics = u13,
                filter = u8.filter,
                friendCount = if u8.filter ~= filterStates.All then v22 else v23,
                isDisabled = v23 == 0,
                onActivated = if not FFlagConnectionManagementChips then v18 else v20,
                maxWidth = if not FFlagConnectionManagementChips then nil else 640,
                canAccessTrustedContacts = if not FFlagConnectionManagementChips then nil else u77,
            }
        ),
    }
    v45.NoResultsView = if not v25 then
        nil
    else
        if not FFlagTrustedFriendCandidatesSection then
            React.createElement(
                EmptyResultsView,
                {layoutOrder = 6}
            )
        else
            if v1 then nil else React.createElement(
                EmptyResultsView,
                {layoutOrder = 6}
            )
    v45.NoFriendsView = if not v24 then
        nil
    else
        React.createElement(
            NoFriendsView,
            {layoutOrder = 6, pageLoadingTimeReport = u117, openAddFriendsPage = v21}
        )
    v45.UserListLayoutAdaptor = if not FFlagFriendsPageUserListEnabled or v25 or v24 then
        nil
    else
        React.createElement(
            UserListLayoutAdaptor,
            {
                layoutOrder = 6,
                isScrollEnabled = false,
                layoutMode = LayoutMode.Vertical,
                header = {title = u3.peopleYouMayKnow},
                entities = a1.friends,
                renderRow = v6,
                ctaConfig = if not FFlagFriendsPageUserListCtaEnabled then nil else u192,
                configs = u224,
                hasMore = fetchMoreFriends,
                onLoadMore = v27,
            }
        )
    v45.FriendsGridView = if FFlagFriendsPageUserListEnabled or v25 or v24 then
        nil
    else
        React.createElement(
            CollectionGrid,
            {
                LayoutOrder = 6,
                containerRef = v37,
                items = a1.friends,
                verticalScrollingFrameRef = v30,
                renderItem = v17,
                getItemHeight = v19,
                numColumns = v31.itemsPerRow,
                columnGap = GridHorizontalSpacing,
                verticalPadding = v28,
                onContainerSizeChanged = v29,
            }
        )
    v45.TrustedFriendCandidatesSection = if not FFlagTrustedFriendCandidatesSection or not v1 then
        nil
    else
        if not FFlagFriendsDeepLinkScrollToCandidates then
            React.createElement(
                TrustedFriendCandidatesHost.TrustedFriendCandidatesHost,
                {layoutOrder = 7, refreshSignal = u202}
            )
        else
            React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 7,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    ref = if u8.initialSection ~= pageSections.TrustedFriendCandidates then nil else v34,
                },
                {
                    Content = React.createElement(
                        TrustedFriendCandidatesHost.TrustedFriendCandidatesHost,
                        {layoutOrder = 1, refreshSignal = u202}
                    ),
                }
            )
    v45.showMoreFrame = if FFlagFriendsPageUserListEnabled or not fetchMoreFriends then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 7,
                Size = UDim2.new(1, 0, 0, Constants.CTA_BUTTON_HEIGHT),
            },
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, 2),
                        PaddingRight = UDim.new(0, 2),
                        PaddingTop = UDim.new(0, 10),
                    }
                ),
                showMoreButton = React.createElement(
                    Button,
                    {
                        buttonType = ButtonType.Secondary,
                        size = UDim2.new(1, 0, 1, 0),
                        onActivated = v27,
                        text = u3.showMore,
                    }
                ),
            }
        )
    v45.additionalPadding = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 8,
            Size = UDim2.new(1, 0, 0, (if not u36 then 8 else if v24 then 8 else if v25 then 8 else if not v11 then 1000 else 8) + bottom),
        }
    )
    v43.scrollView = createElement_4(RefreshScrollingFrame, v44, v45)
    v41.HorizontalPageMargin = createElement_2(HorizontalPageMargin, v42, v43)

    return (createElement("Frame", v40, v41))
end