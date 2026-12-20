-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomeContentEntryPoint
-- Decompile time: 9.97 ms

local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local ExperienceService = game:GetService("ExperienceService")
local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useSponsoredAdViewabilityDetector = require(Parent.SponsoredAdViewability).useSponsoredAdViewabilityDetector

require(Parent.Navigation)

local AppPage = require(Parent.RobloxAppEnums).AppPage
local Responsive = require(Parent.Responsive)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiPageWrapperEntryPoint = SduiSharedUtilities.SduiPageWrapperEntryPoint
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local useEntrySurfacing = SduiSharedUtilities.useEntrySurfacing
local VideoUtils = require(Parent.VideoUtils)
local refreshHomePage = require(Home.refreshHomePage)
local fetchHomePage = require(Home.fetchHomePage)
local useHomeCollectionLayoutSync = require(Home.useHomeCollectionLayoutSync)
local useHomeStartupSnapshot = require(Home.useHomeStartupSnapshot)
local HomeConstants = require(Home.HomeConstants)
local HomePageSession = require(Home.HomePageSession)
local FFlagLuaAppAddHomeExtraTopPadding = require(Parent.SharedFlags).FFlagLuaAppAddHomeExtraTopPadding
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSduiSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
local FFlagSduiDismissPromptPageScope = require(Parent.SharedFlags).FFlagSduiDismissPromptPageScope
local FFlagAppPageShellScrollToTopFocus = require(Parent.SharedFlags).FFlagAppPageShellScrollToTopFocus
local FFlagAppPageShellScrollTelemetry = require(Parent.SharedFlags).FFlagAppPageShellScrollTelemetry
local FFlagHomePageRefetchOnDataHydrationAccountReset = require(Parent.SharedFlags).FFlagHomePageRefetchOnDataHydrationAccountReset
local FFlagLuaAppSduiHomeSponsoredAdViewability = require(Home.Flags.FFlagLuaAppSduiHomeSponsoredAdViewability)
local FFlagSduiHomeStartupSnapshot = (require(Parent.SharedFlags)).FFlagSduiHomeStartupSnapshot

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 53; types: a1: table, a2: string
    return a1[a2] or a1.navigation and a1.navigation.getParam(a2)
end

local function getCommittedHomeSessionId(a1) -- Line: 58; upvalues: HomePageSession (val)
    local v1 = HomePageSession:GetCommittedSignal()(a1)

    if v1 then
        return v1.sessionId
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 63
    -- upvalues: HomeConstants (val), FFlagLuaAppAddHomeExtraTopPadding (val), useEntrySurfacing (val)
    -- upvalues: FFlagSduiDismissPromptPageScope (val), usePageScopeRef (val), React (val), SduiSharedUtilities (val)
    -- upvalues: AppPage (val), FFlagHomePageRefetchOnDataHydrationAccountReset (val), fetchHomePage (val), Home (val)
    -- upvalues: useHomeCollectionLayoutSync (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val), Responsive (val)
    -- upvalues: VideoUtils (val), FFlagLuaAppSduiHomeSponsoredAdViewability (val), SignalsReact (val)
    -- upvalues: getCommittedHomeSessionId (val), useSponsoredAdViewabilityDetector (val)
    -- upvalues: AppLifecycleObserverService (val), FFlagSduiHomeStartupSnapshot (val), useHomeStartupSnapshot (val)
    -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (val), ExperienceService (val)
    -- upvalues: SduiPageWrapperEntryPoint (val), refreshHomePage (val), FFlagAppPageShellScrollTelemetry (val)
    -- upvalues: FFlagAppPageShellScrollToTopFocus (val)
    -- types: a1: table
    local v1, v2, v3
    local ConfigKey = HomeConstants.ConfigKey
    local v4 = nil

    if FFlagLuaAppAddHomeExtraTopPadding then
        local v5 = useEntrySurfacing(ConfigKey, HomeConstants.ContentIdentifier, "fullPage")
        local contentTopPadding = v5 and v5.contentTopPadding or 0
        v4 = (a1.feedTopMargin or 0) + contentTopPadding
    end

    if FFlagSduiDismissPromptPageScope then
        usePageScopeRef(ConfigKey)
    end

    local pageTimer = a1.pageTimer

    if not pageTimer then
        pageTimer = a1.navigation

        if pageTimer then
            pageTimer = a1.navigation.getParam("pageTimer")
        end
    end

    local v6 = {ConfigKey, pageTimer}
    local u43 = React.useMemo(
        function() -- Line: 77; upvalues: pageTimer (val), SduiSharedUtilities (upval), AppPage (upval)
            return pageTimer or SduiSharedUtilities.SduiLoadTimer.createLoadTimer(AppPage.Home)
        end,
        v6
    )
    local v7 = nil

    if FFlagHomePageRefetchOnDataHydrationAccountReset then
        v7 = SduiSharedUtilities.useDataHydrationAccountGeneration()
    end

    local v8 = {ConfigKey, u43, if not FFlagHomePageRefetchOnDataHydrationAccountReset then nil else v7}
    React.useEffect(
        function() -- Line: 87; upvalues: fetchHomePage (upval), u43 (val)
            fetchHomePage(u43)
        end,
        v8
    )

    React.useEffect(
        function() -- Line: 97; upvalues: Home (upval)
            return require(Home.getHomePageAutoRefreshStore)(false).start()
        end,
        {}
    )

    useHomeCollectionLayoutSync()

    if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
        local u107 = Responsive.usePreferredInput() == Responsive.Input.Touch
        local v9 = {u107}
        v6 = React.useMemo(
            function() -- Line: 115; upvalues: VideoUtils (upval), u107 (val)
                return VideoUtils.FeedVideoPlaybackContext.new(u107)
            end,
            v9
        )
    else
        local v10 = Responsive.usePreferredInput()
        v8 = v10 == Responsive.Input.Pointer
        v3 = VideoUtils.getPlaybackDetectionMethod(v10, v8)
        v6 = VideoUtils.useFeedVideoPlaybackContext(nil, nil, v3)
    end

    local u125 = nil

    if FFlagLuaAppSduiHomeSponsoredAdViewability then
        v3, v1 = React.useState(nil)
        u125 = v1

        useSponsoredAdViewabilityDetector(v3, SignalsReact.useSignalState(getCommittedHomeSessionId), AppLifecycleObserverService)
    end

    v3 = nil

    if FFlagSduiHomeStartupSnapshot then
        local u141
        v1, u141 = React.useState(nil)

        useHomeStartupSnapshot(v1, a1.navigation)

        v2 = {u125}
        v3 = React.useCallback(
            function(a1) -- Line: 132; upvalues: u141 (val), u125 (ref); types: a1: userdata?
                u141(a1)

                if u125 then
                    u125(a1)
                end
            end,
            v2
        )
    end

    if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
        local u169 = Responsive.usePreferredInput() == Responsive.Input.Touch
        local viewportVideoAutoplayController = if not v6 then nil else v6.viewportVideoAutoplayController
        v2 = {viewportVideoAutoplayController, u169}

        React.useEffect(
            function()
                -- Line: 145
                -- upvalues: viewportVideoAutoplayController (val), u169 (val), AppLifecycleObserverService (upval)
                -- upvalues: VideoUtils (upval), ExperienceService (upval)
                if not viewportVideoAutoplayController then
                    return nil
                end

                viewportVideoAutoplayController:setSuppressDetectorsDuringScroll(u169)

                if not u169 then
                    return nil
                end

                local u14 = AppLifecycleObserverService.OnHide:Connect(function()
                    -- Line: 155
                    -- upvalues: viewportVideoAutoplayController (upval), VideoUtils (upval)
                    viewportVideoAutoplayController:reset(VideoUtils.AnalyticsEnums.VideoEndReason.AppBackgrounded)
                end)
                local u19 = ExperienceService:RegisterForExperienceJoin(function()
                    -- Line: 158
                    -- upvalues: viewportVideoAutoplayController (upval), VideoUtils (upval)
                    viewportVideoAutoplayController:reset(VideoUtils.AnalyticsEnums.VideoEndReason.ExperienceLaunched)
                end)

                return function() -- Line: 162; upvalues: u14 (val), u19 (val)
                    u14:Disconnect()
                    u19:Disconnect()
                end
            end,
            v2
        )
    end

    return (React.createElement(
        SduiPageWrapperEntryPoint,
        {
            ref = if not FFlagSduiHomeStartupSnapshot then
                if not FFlagLuaAppSduiHomeSponsoredAdViewability then nil else u125
            else
                v3,
            appPage = AppPage.Home,
            configKey = ConfigKey,
            contentIdentifier = HomeConstants.ContentIdentifier,
            pageTimer = u43,
            refresh = refreshHomePage,
            scrollPerformanceIntervalName = if not FFlagAppPageShellScrollTelemetry then nil else "LuaApp_Home_Scroll",
            pageTopPadding = a1.pageTopPadding,
            feedTopMargin = if not FFlagLuaAppAddHomeExtraTopPadding then a1.feedTopMargin else v4,
            stickyTopPadding = a1.feedTopMargin,
            scrollAway = a1.scrollAway,
            videoPlaybackContext = v6,
            handleBackButton = if not FFlagAppPageShellScrollToTopFocus then nil else false,
            defaultFocusRef = if not FFlagAppPageShellScrollToTopFocus then nil else a1.defaultFocusRef,
            backgroundStyle = a1.backgroundStyle,
            stickyBackgroundStyle = a1.stickyBackgroundStyle,
        }
    ))
end)