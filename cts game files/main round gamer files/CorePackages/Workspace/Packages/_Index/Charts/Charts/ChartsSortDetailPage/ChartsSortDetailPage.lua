-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsSortDetailPage.ChartsSortDetailPage
-- Decompile time: 4.48 ms

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent

require(Parent.Navigation)

local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local CompositionTags = require(Parent.AppComposition).CompositionTags
local AppPage = RobloxAppEnums.AppPage
local FFlagSduiChartsSeeAllLogExposure = require(Charts.Flags.FFlagSduiChartsSeeAllLogExposure)
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local ChartsConstants = require(Charts.ChartsPage.ChartsConstants)
local ChartsPageScopeFields = require(Charts.ChartsPage.ChartsPageScopeFields)
local ChartsSortDetailConstants = require(Charts.ChartsSortDetailPage.ChartsSortDetailConstants)
local ChartsSortDetailScopeFields = require(Charts.ChartsSortDetailPage.ChartsSortDetailScopeFields)
local fetchChartsSortDetail = require(Charts.ChartsSortDetailPage.fetchChartsSortDetail)
local getChartsSortDetailPageKey = require(Charts.ChartsSortDetailPage.getChartsSortDetailPageKey)
local logChartsSeeAllExposure = if not FFlagSduiChartsSeeAllLogExposure then
    nil
else
    require(Charts.ChartsSortDetailPage.logChartsSeeAllExposure)

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 39; types: a1: table, a2: string
    return a1[a2] or a1.navigation and a1.navigation.getParam(a2)
end

return React.memo(function(a1)
    -- Line: 43
    -- upvalues: React (val), getSduiClientPageScope (val), ChartsConstants (val), ChartsPageScopeFields (val)
    -- upvalues: getChartsSortDetailPageKey (val), usePageScopeRef (val), ChartsSortDetailScopeFields (val)
    -- upvalues: SduiSurfaceLoadTimeTracker (val), ChartsSortDetailConstants (val), fetchChartsSortDetail (val)
    -- upvalues: FFlagSduiChartsSeeAllLogExposure (val), logChartsSeeAllExposure (val), SduiPageEntryPoint (val)
    -- upvalues: AppPage (val), CompositionTags (val)
    -- types: a1: table
    local sortId = a1.sortId

    if not sortId then
        sortId = a1.navigation

        if sortId then
            sortId = a1.navigation.getParam("sortId")
        end
    end

    local u17 = getChartsSortDetailPageKey(
        sortId,
        nil,
        (React.useMemo(
            function()
                -- Line: 48
                -- upvalues: getSduiClientPageScope (upval), ChartsConstants (upval), ChartsPageScopeFields (upval)
                return getSduiClientPageScope(ChartsConstants.ConfigKey).get(ChartsPageScopeFields.FilterSelections)
            end,
            {}
        ))
    )
    local pageTimer = a1.pageTimer

    if not pageTimer then
        pageTimer = a1.navigation

        if pageTimer then
            pageTimer = a1.navigation.getParam("pageTimer")
        end
    end

    usePageScopeRef(u17)

    local v1 = {u17, sortId}
    React.useMemo(
        function()
            -- Line: 55
            -- upvalues: getSduiClientPageScope (upval), u17 (val), ChartsSortDetailScopeFields (upval), sortId (val)
            getSduiClientPageScope(u17).set(ChartsSortDetailScopeFields.SelectedSortId, sortId)
        end,
        v1
    )

    v1 = {u17, pageTimer}
    local u44 = React.useMemo(
        function()
            -- Line: 59
            -- upvalues: pageTimer (val), SduiSurfaceLoadTimeTracker (upval), u17 (val)
            -- upvalues: ChartsSortDetailConstants (upval), getSduiClientPageScope (upval)
            local v1 = pageTimer
                or SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                    u17,
                    {
                        eventName = ChartsSortDetailConstants.SurfaceLoadTimeEventName,
                        metadata = {page = "mount"},
                    }
                )
            getSduiClientPageScope(u17).set(SduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY, v1)

            return v1
        end,
        v1
    )
    local v2 = {sortId, u44}

    React.useEffect(
        function() -- Line: 71; upvalues: sortId (val), fetchChartsSortDetail (upval), u44 (val)
            if sortId then
                fetchChartsSortDetail(sortId, u44)
            end
        end,
        v2
    )

    if FFlagSduiChartsSeeAllLogExposure then
        React.useEffect(
            function() -- Line: 80; upvalues: sortId (val), logChartsSeeAllExposure (upval)
                if sortId then
                    logChartsSeeAllExposure()
                end
            end,
            {}
        )
    end

    v2 = {sortId, u17}
    local v3 = React.useCallback(
        function()
            -- Line: 87
            -- upvalues: sortId (val), SduiSurfaceLoadTimeTracker (upval), u17 (val), ChartsSortDetailConstants (upval)
            -- upvalues: fetchChartsSortDetail (upval)
            if sortId then
                local v1 = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                    u17,
                    {
                        eventName = ChartsSortDetailConstants.SurfaceLoadTimeEventName,
                        metadata = {page = "refresh"},
                    }
                )
                v1.start("refresh")
                fetchChartsSortDetail(sortId, v1)
            end
        end,
        v2
    )
    local useMemo_4 = React.useMemo
    local v4 = {a1.pageContext}
    v1 = useMemo_4(
        function() -- Line: 100; upvalues: a1 (val)
            if a1.pageContext then
                return {pageContext = a1.pageContext}
            end

            return nil
        end,
        v4
    )

    if sortId == nil then
        return nil
    end

    local createElement = React.createElement
    local v5 = {includeNavigationHeaderBar = false}
    local pageContext = a1.pageContext or AppPage.Games
    v5.appPage = pageContext
    v5.routeName = AppPage.GamesList
    v5.configKey = u17
    v5.pageTimer = u44
    v5.refresh = v3
    v5.contentTag = CompositionTags.ContentRegion.Body
    v5.stickyContentTag = CompositionTags.ContentRegion.Header
    v5.additionalAnalyticsData = v1
    v5.pageTopPadding = a1.pageTopPadding
    v5.backgroundStyle = a1.backgroundStyle
    v5.feedBackgroundStyle = a1.backgroundStyle

    return createElement(SduiPageEntryPoint, v5)
end)