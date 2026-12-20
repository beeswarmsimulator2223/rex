-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsPage.ChartsContentEntryPoint
-- Decompile time: 3.14 ms

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent

require(Parent.Navigation)

local React = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local CompositionTags = require(Parent.AppComposition).CompositionTags
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local fetchChartsPage = require(Charts.ChartsPage.fetchChartsPage)
local ChartsConstants = require(Charts.ChartsPage.ChartsConstants)

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 30; types: a1: table, a2: string
    return a1[a2] or a1.navigation and a1.navigation.getParam(a2)
end

return React.memo(function(a1)
    -- Line: 34
    -- upvalues: ChartsConstants (val), usePageScopeRef (val), React (val), getSduiClientPageScope (val)
    -- upvalues: SduiSurfaceLoadTimeTracker (val), fetchChartsPage (val), SduiPageEntryPoint (val), AppPage (val)
    -- upvalues: CompositionTags (val)
    -- types: a1: table
    local ConfigKey = ChartsConstants.ConfigKey
    local pageTimer = a1.pageTimer

    if not pageTimer then
        pageTimer = a1.navigation

        if pageTimer then
            pageTimer = a1.navigation.getParam("pageTimer")
        end
    end

    usePageScopeRef(ConfigKey)

    local v1 = {ConfigKey, pageTimer}
    local u20 = React.useMemo(
        function()
            -- Line: 39
            -- upvalues: pageTimer (val), getSduiClientPageScope (upval), ConfigKey (val)
            -- upvalues: SduiSurfaceLoadTimeTracker (upval), ChartsConstants (upval)
            if pageTimer then
                getSduiClientPageScope(ConfigKey).set(SduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY, pageTimer)
                return pageTimer
            end

            local v1 = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                ConfigKey,
                {
                    eventName = ChartsConstants.SurfaceLoadTimeEventName,
                    metadata = {page = "mount"},
                }
            )
            v1.start("mount")
            getSduiClientPageScope(ConfigKey).set(SduiSurfaceLoadTimeTracker.SURFACE_LOAD_TIME_PAGE_SCOPE_KEY, v1)

            return v1
        end,
        v1
    )
    local v2 = {ConfigKey, u20}

    React.useEffect(
        function() -- Line: 58; upvalues: fetchChartsPage (upval), u20 (val)
            fetchChartsPage(u20)
        end,
        v2
    )

    return React.createElement(
        SduiPageEntryPoint,
        {
            includeNavigationHeaderBar = false,
            appPage = AppPage.Games,
            configKey = ConfigKey,
            pageTimer = u20,
            refresh = React.useCallback(
                function()
                    -- Line: 62
                    -- upvalues: SduiSurfaceLoadTimeTracker (upval), ConfigKey (val), ChartsConstants (upval)
                    -- upvalues: fetchChartsPage (upval)
                    local v1 = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
                        ConfigKey,
                        {
                            eventName = ChartsConstants.SurfaceLoadTimeEventName,
                            metadata = {page = "refresh"},
                        }
                    )
                    v1.start("refresh")

                    return fetchChartsPage(v1, true)
                end,
                {ConfigKey}
            ),
            contentTag = CompositionTags.ContentRegion.Body,
            stickyContentTag = CompositionTags.ContentRegion.Header,
            scrollPerformanceIntervalName = ChartsConstants.ScrollPerformanceIntervalName,
            pageTopPadding = a1.pageTopPadding,
            feedTopMargin = a1.feedTopMargin,
            scrollAway = a1.scrollAway,
            backgroundStyle = a1.backgroundStyle,
            feedBackgroundStyle = a1.backgroundStyle,
        }
    )
end)