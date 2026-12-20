-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomeSortDetailPage.HomeSortDetailPage
-- Decompile time: 7.78 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local LoggingProtocol = require(Parent.LoggingProtocol)

require(Parent.Navigation)

local React = require(Parent.React)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local sortDeeplinkFailureCounter = require(Parent.DiscoveryAnalytics).Events.sortDeeplinkFailureCounter
local buildHomeSortDetailPageEntry = require(Home.HomeSortDetailPage.buildHomeSortDetailPageEntry)
local fetchHomeSortDetail = require(Home.HomeSortDetailPage.fetchHomeSortDetail)
local getHomeSortDetailPageKey = require(Home.HomeSortDetailPage.getHomeSortDetailPageKey)
local HomeConstants = require(Home.HomeConstants)
local HomeSortDetailConstants = require(Home.HomeSortDetailPage.HomeSortDetailConstants)
local HomeSortDetailScopeFields = require(Home.HomeSortDetailPage.HomeSortDetailScopeFields)
local fetchHomePage = require(Home.fetchHomePage)
local refreshHomePage = require(Home.refreshHomePage)
local SduiPageWrapperEntryPoint = SduiSharedUtilities.SduiPageWrapperEntryPoint
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local UiStatus = SduiSharedUtilities.UiStatus
local useInputData = SduiSharedUtilities.useInputData
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local useUiStatus = SduiSharedUtilities.useUiStatus
local FFlagLuaAppSduiHomeSortDetailPageContext = (require(Parent.SharedFlags)).FFlagLuaAppSduiHomeSortDetailPageContext

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 48; types: a1: table, a2: string
    return a1[a2] or a1.navigation and a1.navigation.getParam(a2)
end

return React.memo(function(a1)
    -- Line: 52
    -- upvalues: getHomeSortDetailPageKey (val), useInputData (val), HomeConstants (val), useUiStatus (val), React (val)
    -- upvalues: usePageScopeRef (val), SduiSharedUtilities (val), HomeSortDetailScopeFields (val)
    -- upvalues: SduiSurfaceLoadTimeTracker (val), HomeSortDetailConstants (val), LoggingProtocol (val)
    -- upvalues: sortDeeplinkFailureCounter (val), fetchHomePage (val), UiStatus (val)
    -- upvalues: buildHomeSortDetailPageEntry (val), fetchHomeSortDetail (val), refreshHomePage (val)
    -- upvalues: SduiPageWrapperEntryPoint (val), FFlagLuaAppSduiHomeSortDetailPageContext (val), AppPage (val)
    -- types: a1: table
    local sortId = a1.sortId

    if not sortId then
        sortId = a1.navigation

        if sortId then
            sortId = a1.navigation.getParam("sortId")
        end
    end

    local sortIndex = a1.sortIndex

    if not sortIndex then
        sortIndex = a1.navigation

        if sortIndex then
            sortIndex = a1.navigation.getParam("sortIndex")
        end
    end

    local u20 = getHomeSortDetailPageKey(sortId, sortIndex)
    local pageTimer = a1.pageTimer

    if not pageTimer then
        pageTimer = a1.navigation

        if pageTimer then
            pageTimer = a1.navigation.getParam("pageTimer")
        end
    end

    local u33 = useInputData(HomeConstants.ConfigKey, HomeConstants.ContentIdentifier)
    local u37 = useUiStatus(HomeConstants.ConfigKey)
    local u41 = useUiStatus(u20)
    local u45 = React.useRef(nil)
    local u49 = React.useRef(false)

    usePageScopeRef(u20)

    local v1 = {u20, sortId, sortIndex}
    React.useMemo(
        function()
            -- Line: 65
            -- upvalues: SduiSharedUtilities (upval), u20 (val), HomeSortDetailScopeFields (upval), sortId (val)
            -- upvalues: sortIndex (val)
            local v1 = SduiSharedUtilities.getSduiClientPageScope(u20)
            v1.set(HomeSortDetailScopeFields.SelectedSortId, sortId)
            v1.set(HomeSortDetailScopeFields.SelectedSortIndex, sortIndex)
        end,
        v1
    )

    v1 = {u20, pageTimer}
    local u70 = React.useMemo(
        function()
            -- Line: 71
            -- upvalues: pageTimer (val), SduiSurfaceLoadTimeTracker (upval), HomeSortDetailConstants (upval)
            -- upvalues: SduiSharedUtilities (upval), u20 (val)
            local v1 = pageTimer
                or SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                    HomeSortDetailConstants.SurfaceKey,
                    {
                        eventName = HomeSortDetailConstants.SurfaceLoadTimeEventName,
                        metadata = {page = "mount"},
                    }
                )
            SduiSharedUtilities.getSduiClientPageScope(u20).set(SduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY, v1)

            return v1
        end,
        v1
    )
    local useCallback = React.useCallback
    local v2 = {a1.onSortUnavailable, sortId}
    local u78 = useCallback(
        function(a1_2)
            -- Line: 84
            -- upvalues: u49 (val), LoggingProtocol (upval), sortDeeplinkFailureCounter (upval), sortId (val), a1 (val)
            -- types: a1_2: string
            if u49.current then
                return
            end

            u49.current = true
            LoggingProtocol.default:logRobloxTelemetryCounter(
                sortDeeplinkFailureCounter,
                1,
                {isOmni = true, reason = a1_2, sortName = sortId}
            )

            if a1.onSortUnavailable then
                a1.onSortUnavailable()
            end
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 99; upvalues: fetchHomePage (upval), SduiSharedUtilities (upval), HomeConstants (upval)
            fetchHomePage(SduiSharedUtilities.SduiLoadTimer.createLoadTimer(HomeConstants.ConfigKey))
        end,
        {}
    )

    local v3 = {u20, u33, u37, u70, u78, sortId, sortIndex}
    React.useEffect(
        function()
            -- Line: 104
            -- upvalues: sortId (val), u78 (val), u37 (val), UiStatus (upval), u33 (val)
            -- upvalues: buildHomeSortDetailPageEntry (upval), sortIndex (val), u45 (val), u20 (val)
            -- upvalues: fetchHomeSortDetail (upval), u70 (val)
            if sortId == nil then
                u78("InvalidSort")
                return
            end

            if u37 == UiStatus.Error then
                u78("SortTokenFetchFailed")
                return
            end

            if u37 == UiStatus.Resolved and u33 ~= nil then
                if buildHomeSortDetailPageEntry(sortId, sortIndex) == nil then
                    u78("InvalidSort")
                    return
                end

                if u45.current ~= u20 then
                    u45.current = u20

                    if fetchHomeSortDetail(sortId, sortIndex, u70) == nil then
                        u78("SortTokenFetchFailed")
                    end
                end
            end
        end,
        v3
    )

    v3 = {u20, u41, u33, u37, u78, sortId, sortIndex}
    React.useEffect(
        function()
            -- Line: 142
            -- upvalues: u41 (val), UiStatus (upval), u78 (val), u37 (val), u33 (val), sortId (val)
            -- upvalues: buildHomeSortDetailPageEntry (upval), sortIndex (val), SduiSharedUtilities (upval), u20 (val)
            if u41 == UiStatus.Error then
                u78("SortTokenFetchFailed")
                return
            end

            if u41 == UiStatus.Resolved
                and u37 == UiStatus.Resolved
                and u33 ~= nil
                and sortId ~= nil then
                local v1 = buildHomeSortDetailPageEntry(sortId, sortIndex)
                local v2 = SduiSharedUtilities.getSduiApiStore().getRootConfig(u20, false) ~= nil

                if v1 == nil or not v2 then
                    u78("InvalidSort")
                end
            end
        end,
        v3
    )

    v3 = {sortId}
    v1 = React.useCallback(
        function()
            -- Line: 174
            -- upvalues: sortId (val), SduiSurfaceLoadTimeTracker (upval), HomeSortDetailConstants (upval)
            -- upvalues: refreshHomePage (upval)
            if sortId == nil then
                return nil
            end

            local u10 = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                HomeSortDetailConstants.SurfaceKey,
                {
                    eventName = HomeSortDetailConstants.SurfaceLoadTimeEventName,
                    metadata = {page = "refresh"},
                }
            )
            u10.start("refresh")

            local v1 = refreshHomePage()

            if v1 then
                return v1:finally(function() -- Line: 189; upvalues: u10 (val)
                    u10.logRefreshComplete()
                end)
            end

            u10.logRefreshComplete()

            return nil
        end,
        v3
    )

    if sortId == nil then
        return nil
    end

    local createElement = React.createElement
    local v4 = {}
    local pageContext = FFlagLuaAppSduiHomeSortDetailPageContext and a1.pageContext or AppPage.Home
    v4.appPage = pageContext
    v4.routeName = AppPage.GamesList
    v4.configKey = u20
    v4.contentIdentifier = HomeSortDetailConstants.Identifier
    v4.pageTimer = u70
    v4.refresh = v1
    local v5 = {}
    local pageContext_2 = a1.pageContext or AppPage.Home
    v5.pageContext = pageContext_2
    v4.additionalAnalyticsData = v5
    v4.pageTopPadding = a1.pageTopPadding
    v4.backgroundStyle = a1.backgroundStyle

    return createElement(SduiPageWrapperEntryPoint, v4)
end)