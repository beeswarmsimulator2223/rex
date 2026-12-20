-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildHomeTabs.BuildHomeTabsContainer
-- Decompile time: 18.54 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.Foundation)

local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceFoundationTabs = require(BuildExperience.Flags.FFlagBuildExperienceFoundationTabs)
local FFlagBuildExperienceUnreadDotPolish = require(BuildExperience.Flags.FFlagBuildExperienceUnreadDotPolish)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildExperienceUnreadMetrics = require(BuildExperience.Flags.FFlagBuildExperienceUnreadMetrics)
local FFlagBuildExperienceHomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local BuildHomeTabsView = require(script.Parent.BuildHomeTabsView)

require(BuildExperience.Chat.chatTypes)

local createBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

local GamesFilter = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)
local GetPreviewsFilterStore = require(BuildExperience.Stores.GetPreviewsFilterStore)
local MyCreationsFilterContainer = require(BuildExperience.Components.MyCreationsFilter.MyCreationsFilterContainer)
local PreviewsTabView = require(BuildExperience.Components.PreviewsTab.PreviewsTabView)
local useBuildHomeTabsFillBehavior = require(script.Parent.useBuildHomeTabsFillBehavior)
local useBuildHomeTabsViewModel = require(script.Parent.useBuildHomeTabsViewModel)
local usePreviewResults = require(BuildExperience.Components.PreviewsTab.usePreviewResults)
local usePreviewsTabViewModel = require(BuildExperience.Components.PreviewsTab.usePreviewsTabViewModel)
local unreadDotTelemetry = if not FFlagBuildExperienceUnreadMetrics then
    nil
else
    require(BuildExperience.Telemetry.unreadDotTelemetry)
local BuildInspirationTab = if not FFlagBuildInspirationTab then
    nil
else
    require(BuildExperience.Inspiration.BuildInspirationTab)
local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local u124 = {GamesFilter.All, GamesFilter.GroupGames, GamesFilter.SharedGames}
local u130 = {games = GamesFilter.SharedGames}

return function(a1)
    -- Line: 58
    -- upvalues: GetPreviewsFilterStore (val), FFlagBuildExperienceUnreadService (val), CreatorAgentChat (val)
    -- upvalues: SignalsReact (val), FFlagBuildExperienceSuggestedContentRating (val)
    -- upvalues: FFlagBuildExperienceUnreadMetrics (val), React (val), useBuildHomeTabsViewModel (val)
    -- upvalues: FFlagBuildUpdatedSearchUXForGA (val), FFlagBuildExperienceHomeTelemetry (val), usePreviewResults (val)
    -- upvalues: BUILD_HOME_TAB (val), FFlagBuildExperienceFoundationTabs (val), useBuildHomeTabsFillBehavior (val)
    -- upvalues: usePreviewsTabViewModel (val), FFlagBuildExperienceUnreadDotPolish (val), unreadDotTelemetry (val)
    -- upvalues: FFlagBuildInspirationTab (val), BuildInspirationTab (val), BuildHomeTabsView (val)
    -- upvalues: PreviewsTabView (val), MyCreationsFilterContainer (val), u130 (val), u124 (val)
    -- types: a1: table
    local v1, v2, v3
    local creatorGroupsStore = a1.creatorGroupsStore
    local previewsFilterStore = a1.previewsFilterStore or GetPreviewsFilterStore()
    local v4 = previewsFilterStore.useFilter()
    local v5 = nil
    local entries = nil
    local v6 = nil
    local v7 = nil
    local u110 = false

    if FFlagBuildExperienceUnreadService then
        local v8
        local unreadStore = a1.unreadStore

        if not unreadStore then
            unreadStore = CreatorAgentChat.getUnreadStore(false)
        end

        v7 = unreadStore
        v1 = unreadStore.getSummary()
        local playtest = unreadStore.getCategory("playtest")
        v2 = SignalsReact.useSignalState(v1.data)
        v3 = SignalsReact.useSignalState(v1.status)
        local v9 = SignalsReact.useSignalState(playtest.data)
        local v10 = SignalsReact.useSignalState(playtest.status)
        v5 = if v3 ~= "Ready" then nil else v2
        entries = if v10 ~= "Ready" then nil else if v9 == nil then nil else v9.entries
        local game = unreadStore.getCategory("game")
        local v11 = SignalsReact.useSignalState(game.data)
        local v12 = SignalsReact.useSignalState(game.status)
        local hasUnreadGames = false

        if v5 ~= nil then
            hasUnreadGames = v5.hasUnreadGames

            if hasUnreadGames then
                hasUnreadGames = not FFlagBuildExperienceSuggestedContentRating

                if hasUnreadGames then
                    hasUnreadGames = CreatorAgentChat.unreadGameDots.hasReasons(v5)
                end
            end
        end

        if v5 ~= nil and hasUnreadGames then
            v5 = table.clone(v5)
            v8 = false

            if v12 == "Ready" then
                v8 = false

                if v11 ~= nil then
                    v8 = CreatorAgentChat.unreadGameDots.anyShowsDot(v11.entries, nil, false)
                end
            end

            v5.hasUnreadGames = v8
        end

        if FFlagBuildExperienceUnreadMetrics then
            v8 = false

            if v3 == "Ready" then
                v8 = not hasUnreadGames or v12 == "Ready"
            end

            u110 = v8
        end

        local v13 = {unreadStore}
        v6 = React.useCallback(
            function() -- Line: 100; upvalues: unreadStore (val)
                unreadStore.refreshCategory("playtest", "PullToRefresh")
                unreadStore.refreshSummary("PullToRefresh")
            end,
            v13
        )
        local u134 = a1.isFocused ~= false
        local v14 = {unreadStore, u134, hasUnreadGames}

        React.useEffect(
            function() -- Line: 105; upvalues: u134 (val), unreadStore (val), hasUnreadGames (val)
                if u134 then
                    unreadStore.refreshCategory("playtest", "Focus")

                    if hasUnreadGames then
                        unreadStore.refreshCategory("game", "Focus")
                    end
                end
            end,
            v14
        )
    end

    local v15 = useBuildHomeTabsViewModel({
        tabStore = a1.tabStore,
        searchQueryStore = if not FFlagBuildUpdatedSearchUXForGA then a1.searchQueryStore else nil,
        isFocused = if not FFlagBuildExperienceHomeTelemetry then nil else a1.isFocused,
        unreadSummary = v5,
    })
    local v16 = {searchStore = a1.searchStore, creatorGroupsStore = creatorGroupsStore, filter = v4}
    v16.searchQueryStore = if not FFlagBuildUpdatedSearchUXForGA then nil else a1.searchQueryStore
    v16.isActiveTab = if not FFlagBuildUpdatedSearchUXForGA then
        nil
    else
        v15.activeTab == BUILD_HOME_TAB.Previews
    v16.isFocused = a1.isFocused
    v1 = usePreviewResults(v16)
    v16 = if not FFlagBuildExperienceFoundationTabs then nil else useBuildHomeTabsFillBehavior()
    v2 = usePreviewsTabViewModel({
        results = v1,
        unreadEntries = entries,
        refreshUnread = v6,
        unreadStore = if not FFlagBuildExperienceUnreadDotPolish then nil else v7,
    })
    v3 = nil

    if FFlagBuildExperienceUnreadMetrics then
        local activeTab = v15.activeTab
        local u290 = entries
        local rows = v2.rows
        local u296 = a1.isFocused ~= false
        local hasUnreadGames_2 = false

        if v5 ~= nil then
            hasUnreadGames_2 = v5.hasUnreadGames
        end

        local hasUnreadPlaytests = false

        if v5 ~= nil then
            hasUnreadPlaytests = v5.hasUnreadPlaytests
        end

        local u310 = v5 ~= nil
        local onTabActivated = v15.onTabActivated

        function v3(a1)
            -- Line: 158
            -- upvalues: activeTab (val), BUILD_HOME_TAB (upval), hasUnreadGames_2 (val), unreadDotTelemetry (upval)
            -- upvalues: hasUnreadPlaytests (val), onTabActivated (val)
            if a1 ~= activeTab then
                if a1 ~= BUILD_HOME_TAB.Games then
                    if a1 == BUILD_HOME_TAB.Previews and hasUnreadPlaytests then
                        unreadDotTelemetry.reportUnreadDotOpened("PlaytestsTab")
                    end
                elseif hasUnreadGames_2 then
                    unreadDotTelemetry.reportUnreadDotOpened("GamesTab")
                elseif a1 == BUILD_HOME_TAB.Previews and hasUnreadPlaytests then
                    unreadDotTelemetry.reportUnreadDotOpened("PlaytestsTab")
                end
            end

            onTabActivated(a1)
        end

        local v17 = {u296, hasUnreadGames_2, hasUnreadPlaytests, u110, u310}

        React.useEffect(
            function()
                -- Line: 168
                -- upvalues: u296 (val), hasUnreadGames_2 (val), unreadDotTelemetry (upval), u110 (ref)
                -- upvalues: hasUnreadPlaytests (val), u310 (val)
                if not u296 then
                    return
                end

                if hasUnreadGames_2 then
                    unreadDotTelemetry.reportUnreadDotShown("GamesTab", "Game", nil, nil)
                elseif u110 then
                    unreadDotTelemetry.forgetDot("GamesTab")
                end

                if hasUnreadPlaytests then
                    unreadDotTelemetry.reportUnreadDotShown("PlaytestsTab", "Playtest", nil, nil)
                    return
                end

                if u310 then
                    unreadDotTelemetry.forgetDot("PlaytestsTab")
                end
            end,
            v17
        )

        local u371 = u296

        if u371 then
            u371 = false

            if u290 ~= nil then
                u371 = activeTab == BUILD_HOME_TAB.Previews
            end
        end

        local v18 = {u290, rows, u371}
        React.useEffect(
            function() -- Line: 185; upvalues: u371 (val), unreadDotTelemetry (upval), u290 (val), rows (val)
                local v1

                if not u371 then
                    return
                end

                local v2 = unreadDotTelemetry.reasonsByUniverseId(u290)

                for i, j in rows do
                    v1 = tostring(j.universeId)

                    if j.hasUnseenAttention ~= true then
                        unreadDotTelemetry.forgetDot("PlaytestRow", v1)
                    else
                        unreadDotTelemetry.reportUnreadDotShown("PlaytestRow", "Playtest", v1, v2[v1])
                    end
                end
            end,
            v18
        )
    end

    return (React.createElement(
        BuildHomeTabsView,
        {
            LayoutOrder = a1.LayoutOrder,
            showTabs = if not FFlagBuildUpdatedSearchUXForGA then v15.showTabs else nil,
            activeTab = v15.activeTab,
            tabs = v15.tabs,
            onTabActivated = if not FFlagBuildExperienceUnreadMetrics then v15.onTabActivated else v3,
            pageOffset = v15.pageOffset,
            tabOrder = v15.tabOrder,
            tabsFillBehavior = v16,
            gamesContent = a1.gamesContent,
            inspirationContent = if not FFlagBuildInspirationTab then
                nil
            else
                React.createElement(
                    BuildInspirationTab,
                    {
                        isActive = v15.activeTab == BUILD_HOME_TAB.Inspiration,
                        onOpenChat = a1.onOpenChat,
                        onOpenSeeMore = a1.onOpenInspirationSeeMore,
                    }
                ),
            previewsContent = React.createElement(
                PreviewsTabView,
                {
                    rows = v2.rows,
                    listStatus = v2.listStatus,
                    loadError = v2.loadError,
                    isLoadingMore = v2.isLoadingMore,
                    failedLoadMore = v2.failedLoadMore,
                    refresh = v2.refresh,
                    loadMoreIfNeeded = v2.loadMoreIfNeeded,
                    retryLoadMore = v2.retryLoadMore,
                    emptyText = v2.emptyText,
                    filterHeader = React.createElement(
                        MyCreationsFilterContainer,
                        {
                            LayoutOrder = 0,
                            testId = "PreviewsFilterView",
                            filterStore = previewsFilterStore,
                            creatorGroupsStore = creatorGroupsStore,
                            groups = v1.previewGroups,
                            defaultFilter = u130,
                            options = u124,
                        }
                    ),
                }
            ),
        }
    ))
end