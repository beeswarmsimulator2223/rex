-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Components.SduiPymkCarousel
-- Decompile time: 7.26 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local PYMKCarousel = require(Parent.PYMKCarousel)
local FriendRecommendations = (require(Parent.DataHydration.FriendsRecommendations)).FriendRecommendations
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local PymkNavigationBridge = require(SocialServerDrivenUi.System.PymkNavigationBridge)
local normalizeDirectRecommendations = require(SocialServerDrivenUi.Common.normalizeDirectRecommendations)
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = SharedFlags.FFlagPymkCarouselExtendProps
local FFlagProfilePlatformSeededPymk = SharedFlags.FFlagProfilePlatformSeededPymk
local u49 = {}

local function readRecommendationHydration(a1, a2, a3) -- Line: 50; types: a1: table
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = a2.getFriendRecommendation(j.id).data(a3)

        if v1 then
            v2[j.id] = v1
        end
    end

    return v2
end

return function(a1)
    -- Line: 67
    -- upvalues: u49 (val), SduiCoreSystem (val), FFlagPymkCarouselExtendProps (val), FriendRecommendations (val)
    -- upvalues: React (val), Signals (val), normalizeDirectRecommendations (val), readRecommendationHydration (val)
    -- upvalues: SignalsReact (val), PymkNavigationBridge (val), SetCurrentToastMessage (val), AppPage (val)
    -- upvalues: PYMKCarousel (val), FFlagLuaAppEnableSduiHomePage (val), FFlagProfilePlatformSeededPymk (val)
    -- types: a1: table
    local items = a1.items

    if not items then
        items = u49
    end

    local analyticsData = a1.analyticsContext.analyticsData or {}
    local dependencies = a1.sduiContext.dependencies
    local u19 = tonumber((SduiCoreSystem.findAnalyticsField("collectionPosition", analyticsData, -1)))
        or -1
    local u21 = a1.startRow or -1
    local u30 = if not FFlagPymkCarouselExtendProps then
        FriendRecommendations.getStore()
    else
        FriendRecommendations.getStore(a1.sduiContext.configKey)
    local v1 = {items, u30}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 77
                -- upvalues: Signals (upval), normalizeDirectRecommendations (upval), items (val)
                -- upvalues: readRecommendationHydration (upval), u30 (val)
                return Signals.createComputed(function(a1)
                    -- Line: 78
                    -- upvalues: normalizeDirectRecommendations (upval), items (upval)
                    -- upvalues: readRecommendationHydration (upval), u30 (upval)
                    return normalizeDirectRecommendations(items, (readRecommendationHydration(items, u30, a1)))
                end)
            end,
            v1
        ))
    )
    local useMemo_2 = React.useMemo
    local v3 = {u19, a1.sduiContext.appPage, a1.sortId, u21}
    v1 = useMemo_2(
        function() -- Line: 87; upvalues: u19 (val), a1 (val), u21 (val)
            return {
                sortIndex = u19,
                appPage = a1.sduiContext.appPage,
                sortId = a1.sortId,
                startRow = u21,
            }
        end,
        v3
    )
    local v4 = React.useCallback(
        function(a1, a2) -- Line: 96; upvalues: PymkNavigationBridge (upval); types: a1: string
            PymkNavigationBridge.requestOpenProfile(a1, a2)
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v5 = {dependencies.dispatch}
    v3 = useCallback_2(
        function(a1) -- Line: 100; upvalues: dependencies (val), SetCurrentToastMessage (upval); types: a1: string
            dependencies.dispatch(
                SetCurrentToastMessage({toastMessage = a1})
            )
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v6 = {dependencies.getNavigation}
    local v7 = useCallback_3(
        function(a1) -- Line: 106; upvalues: dependencies (val), AppPage (upval); types: a1: boolean?
            dependencies.getNavigation().navigate(AppPage.CoHubAddConnections)
        end,
        v6
    )
    local createElement = React.createElement
    local PYMKCarouselEntryPoint = PYMKCarousel.PYMKCarouselEntryPoint
    local v8 = {key = a1.recommendationRequestId, carouselTitle = a1.title or ""}
    v8.recommendations = if not FFlagPymkCarouselExtendProps then
        v2
    else
        if FFlagLuaAppEnableSduiHomePage then
            v2
        else
            if a1.sduiContext.appPage == AppPage.Home then nil else v2
    v8.recommendationSessionId = a1.recommendationRequestId
    v8.openProfilePeekView = v4
    v8.showToast = v3
    v8.goToAddFriendsPage = v7
    v8.pageContext = a1.sduiContext.appPage
    v8.scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal
    v8.sortAnalyticsData = v1
    v8.diagService = dependencies.appAnalytics.Diag
    v8.eventIngestService = dependencies.eventIngest
    v8.appCompositionEnabled = a1.sduiContext.appCompositionEnabled
    v8.onRecommendationsShown = if not FFlagPymkCarouselExtendProps then nil else a1.onRecommendationsShown
    v8.analyticsSurface = if not FFlagPymkCarouselExtendProps then nil else a1.analyticsSurface
    v8.seedUserDisplayName = if not FFlagProfilePlatformSeededPymk then nil else a1.seedUserDisplayName

    return createElement(PYMKCarouselEntryPoint, v8)
end