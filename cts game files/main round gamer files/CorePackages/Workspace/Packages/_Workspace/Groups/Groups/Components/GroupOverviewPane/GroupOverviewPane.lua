-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupOverviewPane.GroupOverviewPane
-- Decompile time: 22.62 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local CompositionTags = require(Parent.AppComposition).CompositionTags
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local constants = require(Groups.Common.constants)
local FFlagGroupSduiPublishContainerWidth = require(Parent.SharedFlags).FFlagGroupSduiPublishContainerWidth
local FFlagSduiGroupTelemetryHandlers = require(Parent.SharedFlags).FFlagSduiGroupTelemetryHandlers
local GroupPageContentLoading = if not FFlagEnableGroupHeader then
    nil
else
    require(Groups.Components.GroupPageFrame.GroupPageContentLoading)
local GroupPageFrameContext = if not FFlagEnableGroupHeader then
    nil
else
    require(Groups.Contexts.GroupPageFrameContext)
local GroupPageFrameSelectionScroll = if not FFlagEnableGroupHeader then
    nil
else
    require(Groups.Components.GroupPageFrame.GroupPageFrameSelectionScroll)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local getCommunityEnterFrom = require(Groups.Analytics.getCommunityEnterFrom)
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)
local fetchGroupSduiPage = require(Groups.Common.fetchGroupSduiPage)
local registerOverviewPaneActions = require(Groups.Common.registerOverviewPaneActions)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
local u102 = FFlagEnableGroupOverviewPane and FFlagEnableGroupSidebarSdui
local refreshSduiPage = if not u102 then nil else require(Groups.Common.refreshSduiPage)
local fetchSduiPageOnMount = if not u102 then nil else require(Groups.Common.fetchSduiPageOnMount)
local DataStatus = require(Parent.DataHydration).DataHydrationTypes.DataStatus
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useOnChange = require(Groups.Hooks.useOnChange)
local u140 = if not u102 then nil else Signals.createSignal(0)
local View = Foundation.View
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local SduiPageNavigationHeader = SduiSharedUtilities.SduiPageNavigationHeader
local SduiPageAnalytics = SduiSharedUtilities.SduiPageAnalytics
local SduiSurfaceLoadTimeTracker = SduiSharedUtilities.SduiSurfaceLoadTimeTracker
local UiStatus = SduiSharedUtilities.UiStatus
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local usePageScopeRef = SduiSharedUtilities.usePageScopeRef
local usePublishContainerWidth = SduiSharedUtilities.usePublishContainerWidth
local useUiStatus = SduiSharedUtilities.useUiStatus

local function createPageTimer(a1, a2)
    -- Line: 90
    -- upvalues: SduiSurfaceLoadTimeTracker (val), SduiPageAnalytics (val)
    -- types: a2: string
    local v1 = SduiSurfaceLoadTimeTracker.createLoadTimerWithSurfaceLoadTime(
        a1.configKey,
        {eventName = "GroupOverviewPane_SurfaceLoadTime", metadata = {page = a2}},
        function(a1_2) -- Line: 94; upvalues: a1 (val), SduiPageAnalytics (upval)
            local v1 = table.clone(a1_2)
            v1.pageKey = a1.surfaceKey

            SduiPageAnalytics.sendLoadTimerEvent(v1)
        end
    )
    v1.start(a2)

    return v1
end

local function useGroupTelemetryAnalyticsData(a1, a2)
    -- Line: 110
    -- upvalues: FFlagEnableGroupHeader (val), React (val), GroupPageFrameContext (val), constants (val)
    -- upvalues: getCommunityEnterFrom (val)
    -- types: a1: string?
    local v1 = if not FFlagEnableGroupHeader then nil else React.useContext(GroupPageFrameContext)
    local v2 = {a2}
    local v3 = React.useMemo(
        function() -- Line: 112
            return (game:GetService("HttpService")):GenerateGUID(false)
        end,
        v2
    )
    local sessionId = if not v1 then v3 else if not v1.sessionId then v3 else v1.sessionId
    local locationTab = if not v1 then constants.OVERVIEW_LOCATION_TAB else v1.locationTab
    local u35 = getCommunityEnterFrom(if not v1 then a1 else v1.enterFrom)

    return React.useMemo(
        function() -- Line: 119; upvalues: a1 (val), a2 (val), sessionId (val), locationTab (val), u35 (val)
            return {
                channel = "communityOverview",
                groupEventContext = "groupHomepage",
                source = a1,
                groupId = tonumber(a2.groupId),
                sessionId = sessionId,
                locationTab = locationTab,
                pageRoute = ("/%*"):format(locationTab),
                enterFrom = u35,
            }
        end,
        {a1, a2, sessionId, locationTab, u35}
    )
end

local function useFinishPageTimerWhenEmpty(a1, a2)
    -- Line: 138
    -- upvalues: useUiStatus (val), useComponentConfig (val), UiStatus (val), React (val)
    -- types: a1: string
    local v1 = useUiStatus(a1)
    local v2 = useComponentConfig(a1, nil) ~= nil
    local u16 = false

    if v1 == UiStatus.Resolved then
        u16 = not v2
    end

    local v3 = {a2, u16}
    React.useEffect(
        function() -- Line: 143; upvalues: u16 (val), a2 (val)
            if u16 then
                a2.logComponentReady()
            end
        end,
        v3
    )
end

local function ContainerWidthFrame(a1)
    -- Line: 152
    -- upvalues: usePublishContainerWidth (val), React (val), FFlagEnableGroupHeader (val)
    -- types: a1: table
    local v1 = usePublishContainerWidth(a1.configKey)
    local createElement = React.createElement
    local v2 = {BackgroundTransparency = 1, BorderSizePixel = 0}
    local v3 = if not FFlagEnableGroupHeader then
        UDim2.fromScale(1, 1)
    else
        if not a1.isAutoHeight then UDim2.fromScale(1, 1) else UDim2.fromScale(1, 0)
    v2.Size = v3
    v2.AutomaticSize = if not FFlagEnableGroupHeader then
        nil
    else
        if not a1.isAutoHeight then nil else Enum.AutomaticSize.Y
    v2.ref = v1

    return createElement("Frame", v2, a1.children)
end

local function GroupOverviewPaneContent(a1)
    -- Line: 164
    -- upvalues: Navigation (val), usePageScopeRef (val), React (val), createPageTimer (val), u102 (val)
    -- upvalues: useGroupsWrapperContext (val), u140 (val), registerOverviewPaneActions (val)
    -- upvalues: fetchSduiPageOnMount (val), constants (val), fetchGroupSduiPage (val), sidebarChangeCounts (val)
    -- upvalues: FFlagEnableGroupHeader (val), SduiSharedUtilities (val), Signals (val), DataStatus (val)
    -- upvalues: refreshSduiPage (val), SignalsReact (val), useOnChange (val), useFinishPageTimerWhenEmpty (val)
    -- upvalues: FFlagSduiGroupTelemetryHandlers (val), useGroupTelemetryAnalyticsData (val)
    -- upvalues: GroupPageFrameContext (val), GroupPageFrameSelectionScroll (val), SduiPageEntryPoint (val)
    -- upvalues: AppPage (val), GroupPageContentLoading (val), View (val), FFlagGroupSduiPublishContainerWidth (val)
    -- upvalues: ContainerWidthFrame (val)
    -- types: a1: table
    local getWebViewReturnCount, v1, v2, v3, v4
    local config = a1.config
    local v5 = Navigation.useRouteName()

    usePageScopeRef(config.configKey)

    local v6 = {config}
    local u13 = React.useMemo(
        function() -- Line: 168; upvalues: createPageTimer (upval), config (val)
            return (createPageTimer(config, "mount"))
        end,
        v6
    )
    local v7, u18 = React.useState(nil)
    local v8 = v7 or u13

    if not u102 then
        getWebViewReturnCount = nil
    else
        getWebViewReturnCount = useGroupsWrapperContext().getWebViewReturnCount

        if not getWebViewReturnCount then
            getWebViewReturnCount = u140
        end
    end

    local v9 = {config, u13, if not u102 then nil else getWebViewReturnCount}
    React.useEffect(
        function()
            -- Line: 180
            -- upvalues: registerOverviewPaneActions (upval), u102 (upval), fetchSduiPageOnMount (upval), config (val)
            -- upvalues: u13 (val), constants (upval), getWebViewReturnCount (val), fetchGroupSduiPage (upval)
            registerOverviewPaneActions()

            if u102 then
                fetchSduiPageOnMount(config, u13, constants.OVERVIEW_STALE_TIME_SEC, getWebViewReturnCount)
                return
            end

            fetchGroupSduiPage(config, u13, nil, constants.OVERVIEW_STALE_TIME_SEC)
        end,
        v9
    )

    v9 = {config, if not u102 then nil else getWebViewReturnCount}
    local u62 = React.useCallback(
        function()
            -- Line: 189
            -- upvalues: createPageTimer (upval), config (val), u18 (val), u102 (upval), sidebarChangeCounts (upval)
            -- upvalues: getWebViewReturnCount (val), fetchGroupSduiPage (upval)
            local v1 = createPageTimer(config, "refresh")
            u18(v1)

            if u102 then
                sidebarChangeCounts.fetchCounted(config, v1, true, nil, getWebViewReturnCount)
                return
            end

            fetchGroupSduiPage(config, v1, true)
        end,
        v9
    )
    local v10 = false

    if FFlagEnableGroupHeader then
        local u69
        v9, u69 = React.useState(false)
        v10 = v9
        v4 = {config}

        React.useEffect(
            function()
                -- Line: 205
                -- upvalues: SduiSharedUtilities (upval), config (val), Signals (upval), DataStatus (upval), u69 (val)
                local u6 = SduiSharedUtilities.getSduiApiStore().getData(config.configKey)
                local u7 = false

                return (Signals.createEffect(function(a1)
                    -- Line: 209
                    -- upvalues: u6 (val), DataStatus (upval), u7 (ref), u69 (upval)
                    local v1, v2
                    local v3 = u6.status(a1)

                    if v3 == DataStatus.Ready then
                        v1 = u6.data(a1)
                        v2 = true

                        if type(v1) == "table" then
                            v2 = next(v1) == nil
                        end

                        u7 = v2
                    end

                    v1 = u69
                    v2 = false

                    if v3 == DataStatus.Failed then
                        v2 = u7
                    end

                    v1(v2)
                end))
            end,
            v4
        )
    end

    if u102 then
        v2 = {config, getWebViewReturnCount}
        local u88 = React.useCallback(
            function() -- Line: 225; upvalues: refreshSduiPage (upval), config (val), getWebViewReturnCount (val)
                return refreshSduiPage(config, false, nil, nil, getWebViewReturnCount)
            end,
            v2
        )
        v3 = {config, u88}

        React.useEffect(
            function() -- Line: 228; upvalues: sidebarChangeCounts (upval), config (val), u88 (val)
                return sidebarChangeCounts.answerMembershipChanges(config.configKey, u88)
            end,
            v3
        )

        v3 = {config, getWebViewReturnCount}
        v1 = React.useCallback(
            function() -- Line: 233; upvalues: refreshSduiPage (upval), config (val), getWebViewReturnCount (val)
                refreshSduiPage(config, true, nil, nil, getWebViewReturnCount)
            end,
            v3
        )

        useOnChange(SignalsReact.useSignalState(getWebViewReturnCount), v1)
    end

    useFinishPageTimerWhenEmpty(config.configKey, v8)

    local useMemo_2 = React.useMemo
    v2 = {a1.source}
    v9 = useMemo_2(
        function() -- Line: 242; upvalues: a1 (val)
            return {channel = "communityOverview", source = a1.source}
        end,
        v2
    )
    v1 = if not FFlagSduiGroupTelemetryHandlers then
        nil
    else
        useGroupTelemetryAnalyticsData(a1.source, config)

    if not FFlagEnableGroupHeader then
        v2 = React.createElement(
            SduiPageEntryPoint,
            {
                disableRootPadding = true,
                appPage = AppPage.Groups,
                routeName = v5,
                configKey = config.configKey,
                pageTimer = v8,
                includeNavigationHeaderBar = a1.includeNavigationHeaderBar,
                onCloseActivated = a1.onCloseActivated,
                refresh = u62,
                additionalAnalyticsData = v1 or v9,
            }
        )

        if not FFlagGroupSduiPublishContainerWidth then
            return v2
        end

        return React.createElement(
            ContainerWidthFrame,
            {configKey = config.configKey},
            {Page = v2}
        )
    end

    local u142 = React.useContext(GroupPageFrameContext)
    assert(u142, "The Overview pane requires its community's page frame")

    v3 = React.createElement(
        GroupPageFrameSelectionScroll,
        {configKey = config.configKey, scrollingFrameRef = u142.scrollingFrameRef}
    )
    v4 = React.createElement(
        SduiPageEntryPoint,
        {
            includeNavigationHeaderBar = false,
            disableRootPadding = true,
            clipsDescendantsOverride = false,
            appPage = AppPage.Groups,
            routeName = v5,
            configKey = config.configKey,
            pageTimer = v8,
            onCloseActivated = u142.onCloseActivated,
            refresh = function() -- Line: 264; upvalues: u62 (val), u142 (val)
                u62()
                u142.retryFailedHeader()
            end,
            contentTag = constants.OVERVIEW_UNDER_HEADER_CONTENT_TAG,
            scrollingFrameRef = u142.scrollingFrameRef,
            additionalAnalyticsData = v1 or v9,
            loadingSlot = React.createElement(GroupPageContentLoading),
            errorSlot = if not v10 then
                nil
            else
                React.createElement(
                    View,
                    {tag = "size-full-0 auto-y", testId = "GroupOverviewPane.EmptyPage"}
                ),
        }
    )

    if not FFlagGroupSduiPublishContainerWidth then
        return React.createElement(
            React.Fragment,
            nil,
            {Page = v4, SelectionScroll = v3}
        )
    end

    return React.createElement(
        ContainerWidthFrame,
        {isAutoHeight = true, configKey = config.configKey},
        {Page = v4, SelectionScroll = v3}
    )
end

local function GroupOverviewPaneEmpty(a1)
    -- Line: 320
    -- upvalues: React (val), View (val), SduiPageNavigationHeader (val), CompositionTags (val)
    -- types: a1: table
    return React.createElement(
        View,
        {testId = "GroupOverviewPane.Empty", tag = "col size-full"},
        {
            Header = if not a1.onBackActivated then
                nil
            else
                React.createElement(
                    SduiPageNavigationHeader,
                    {
                        layoutOrder = 1,
                        navButtonType = "back",
                        contentTag = CompositionTags.ContentRegion.Header,
                        closeCallback = a1.onBackActivated,
                    }
                ),
        }
    )
end

return React.memo(function(a1)
    -- Line: 338
    -- upvalues: useGroupsWrapperContext (val), React (val), getGroupSduiPageConfig (val), View (val)
    -- upvalues: FFlagEnableGroupHeader (val), GroupOverviewPaneContent (val), GroupOverviewPaneEmpty (val)
    -- types: a1: table
    local navigation = a1.navigation
    local groupId = if a1.groupId == nil then
        if not navigation then nil else navigation.getParam("groupId", nil)
    else
        a1.groupId
    local source = if a1.source == nil then
        if not navigation then nil else navigation.getParam("source", nil)
    else
        a1.source
    local goBack = if not navigation then nil else navigation.goBack
    local u22 = useGroupsWrapperContext()
    local useMemo = React.useMemo
    local v1 = {u22.userId, groupId}
    local v2 = useMemo(
        function() -- Line: 351; upvalues: getGroupSduiPageConfig (upval), u22 (val), groupId (val)
            return getGroupSduiPageConfig.getGroupSduiPageConfig("overview", u22.userId, groupId)
        end,
        v1
    )
    local createElement = React.createElement
    local v3 = {}
    local v4 = if not v2 then
        React.createElement(
            GroupOverviewPaneEmpty,
            {onBackActivated = goBack}
        )
    else
        React.createElement(
            GroupOverviewPaneContent,
            {
                key = v2.configKey,
                config = v2,
                includeNavigationHeaderBar = navigation ~= nil,
                onCloseActivated = goBack,
                source = source,
            }
        )
    v3.Content = v4

    return createElement(
        View,
        {
            testId = "GroupOverviewPane",
            tag = if not FFlagEnableGroupHeader then "size-full clip bg-surface-0" else "size-full-0 auto-y",
        },
        v3
    )
end)