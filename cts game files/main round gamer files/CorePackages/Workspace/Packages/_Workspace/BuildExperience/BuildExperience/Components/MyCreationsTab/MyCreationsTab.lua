-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsTab.MyCreationsTab
-- Decompile time: 26.93 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

game:GetService("AppLifecycleObserverService")

local Players = game:GetService("Players")
local FFlagBuildExperienceMyCreationsCreateGameButton = require(BuildExperience.Flags.FFlagBuildExperienceMyCreationsCreateGameButton)
local FFlagBuildExperienceMyCreationsLongPressMenu = require(BuildExperience.Flags.FFlagBuildExperienceMyCreationsLongPressMenu)
local FFlagBuildWithGroups = require(BuildExperience.Flags.FFlagBuildWithGroups)
local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local FFlagBuildExperienceStepList = require(BuildExperience.Flags.FFlagBuildExperienceStepList)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local React = require(Parent.React)
local useLocalization = Localization.Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)

require(Parent.DataHydration.UniverseConfiguration)
require(Parent.DataHydration.UniverseSearch)

local u70 = CreatorAgentChat.FFlagBuildExperienceGameListLiveHeader and FFlagBuildExperienceStepList
local Button = Foundation.Button
local List = Foundation.List
local View = Foundation.View
local RefreshScrollingFrame = LuaSocialLibrariesDeps.SocialLibraries.config({}).Components.RefreshScrollingFrame
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local ListItemInputType = Foundation.Enums.ListItemInputType
local u89 = if not FFlagBuildExperienceMyCreationsLongPressMenu then nil else "MyCreationsTab.NewGameRow"
local BuildEmptyState = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local SearchEmptyState = require(BuildExperience.Components.SearchEmptyState.SearchEmptyState)
local chatConstants = require(script.Parent.Parent.Parent.Chat.chatConstants)

require(script.Parent.Parent.Parent.Chat.chatTypes)

local GetMyCreationsFilterStore = require(script.Parent.Parent.Parent.Stores.GetMyCreationsFilterStore)
local GetSearchQueryStore = require(script.Parent.Parent.Parent.Stores.GetSearchQueryStore)

require(script.Parent.Parent.Parent.Stores.GetSearchQueryStore.createSearchQueryStore)

local useScrollPerformanceTracker = require(script.Parent.Parent.Parent.Telemetry.useScrollPerformanceTracker)
local ExperienceResultsList = require(script.Parent.ExperienceResultsList)
local ExperienceResultsLoadingSkeleton = require(script.Parent.ExperienceResultsLoadingSkeleton)
local MyCreationsFilterContainer = require(BuildExperience.Components.MyCreationsFilter.MyCreationsFilterContainer)
local useMyCreationsResults = require(script.Parent.useMyCreationsResults)

return function(a1)
    -- Line: 142
    -- upvalues: useLocalization (val), LocalizationStrings (val), FFlagBuildExperienceMyCreationsCreateGameButton (val)
    -- upvalues: FFlagBuildUpdatedSearchUXForGA (val), GetSearchQueryStore (val), React (val)
    -- upvalues: useScrollPerformanceTracker (val), FFlagBuildWithGroups (val), GetMyCreationsFilterStore (val)
    -- upvalues: useMyCreationsResults (val), u70 (val), chatConstants (val), Players (val)
    -- upvalues: FFlagBuildExperienceEventContextTelemetry (val), FFlagBuildExperienceMyCreationsLongPressMenu (val)
    -- upvalues: ListItemInputType (val), ExperienceResultsLoadingSkeleton (val), List (val), IconName (val), u89 (val)
    -- upvalues: SearchEmptyState (val), View (val), InputSize (val), BuildEmptyState (val), ExperienceResultsList (val)
    -- upvalues: RefreshScrollingFrame (val), MyCreationsFilterContainer (val), Button (val), ButtonVariant (val)
    -- types: a1: table
    local createElement_6, v1, v2, v3
    local v4 = useLocalization({
        building = LocalizationStrings.MY_CREATIONS_BUILDING,
        buildWithAI = LocalizationStrings.MY_CREATIONS_BUILD_WITH_AI,
        createNewGame = if not FFlagBuildExperienceMyCreationsCreateGameButton then
            nil
        else
            LocalizationStrings.MY_CREATIONS_CREATE_NEW_GAME,
        inputNeeded = LocalizationStrings.MY_CREATIONS_INPUT_NEEDED,
        loadError = LocalizationStrings.MY_CREATIONS_LOAD_ERROR,
        newGame = LocalizationStrings.MY_CREATIONS_NEW_GAME,
        noGames = LocalizationStrings.MY_CREATIONS_NO_GAMES,
        noSearchResults = if not FFlagBuildUpdatedSearchUXForGA then nil else LocalizationStrings.LIBRARY_SEARCH_EMPTY,
        private = LocalizationStrings.MY_CREATIONS_PRIVATE,
        public = LocalizationStrings.MY_CREATIONS_PUBLIC,
        publiclyUnavailable = LocalizationStrings.MY_CREATIONS_PUBLICLY_UNAVAILABLE,
        ready = LocalizationStrings.MY_CREATIONS_READY,
        restricted = LocalizationStrings.MY_CREATIONS_RESTRICTED,
    })
    local buildWithAI = v4.buildWithAI
    local createNewGame = v4.createNewGame
    local loadError = v4.loadError
    local newGame = v4.newGame
    local noGames = v4.noGames
    local searchQueryStore = a1.searchQueryStore or GetSearchQueryStore()
    local u53 = a1.isFocused ~= false
    local v5 = React.useRef(nil)
    local u61 = React.useRef(false)

    useScrollPerformanceTracker("LuaApp_Build_Home_Scroll", v5)

    local v6 = if not FFlagBuildUpdatedSearchUXForGA then searchQueryStore.useShowEmptyState() else nil
    local v7 = if FFlagBuildUpdatedSearchUXForGA then
        searchQueryStore.useIsSearchActive()
    else
        if FFlagBuildWithGroups then
            searchQueryStore.useIsSearchActive()
        else
            if not FFlagBuildExperienceMyCreationsCreateGameButton then
                false
            else
                searchQueryStore.useIsSearchActive()
    local v8 = searchQueryStore.useDraftQuery()
    local filterStore = if not FFlagBuildWithGroups then
        nil
    else
        a1.filterStore or GetMyCreationsFilterStore()
    local v9 = nil

    if FFlagBuildWithGroups then
        v9 = filterStore.useFilter()
    end

    local v10 = {
        creatorAgentChatStore = a1.creatorAgentChatStore,
        unreadStore = a1.unreadStore,
        creatorGroupsStore = a1.creatorGroupsStore,
        configurationStore = a1.configurationStore,
        searchStore = a1.searchStore,
        searchQueryStore = searchQueryStore,
        appLifecycleObserverService = a1.appLifecycleObserverService,
    }
    v10.isActiveTab = if FFlagBuildUpdatedSearchUXForGA then
        a1.isActiveTab
    else
        if not u70 then nil else a1.isActiveTab
    v10.isFocused = u53
    v10.pollingIntervalSeconds = a1.pollingIntervalSeconds
    v10.userId = a1.userId
    v10.filter = if FFlagBuildUpdatedSearchUXForGA then v9 else if not v7 then v9 else nil
    local u148 = useMyCreationsResults(v10)
    local displayedItems = u148.displayedItems
    local items = u148.items
    local hasPendingSummary = u148.hasPendingSummary
    local listStatus = u148.listStatus
    local hasDisplayedResult = u148.hasDisplayedResult
    local failedLoadMore = u148.failedLoadMore
    local retryLoadMore = u148.retryLoadMore
    local refresh = u148.refresh
    local loadMoreIfNeeded = u148.loadMoreIfNeeded
    local useCallback = React.useCallback
    local v11 = {a1.onOpenChat}
    local u174 = useCallback(
        function(a1_2)
            -- Line: 211
            -- upvalues: u61 (val), a1 (val), chatConstants (upval), Players (upval)
            -- upvalues: FFlagBuildExperienceEventContextTelemetry (upval)
            u61.current = true
            a1.onOpenChat(
                {
                    isNewGameTarget = true,
                    experienceName = chatConstants.BUILD_CHAT_PAGE_TITLE,
                    creatorName = if not Players.LocalPlayer then nil else Players.LocalPlayer.Name,
                },
                if not FFlagBuildExperienceEventContextTelemetry then nil else if a1_2 ~= "auto_new_game" then "new_game" else "auto_new_game"
            )
        end,
        v11
    )

    if not FFlagBuildUpdatedSearchUXForGA or not FFlagBuildExperienceEventContextTelemetry then
        v1 = nil
    else
        local useCallback_2 = React.useCallback
        local v12 = {a1.onOpenChat, u148.query}
        v1 = useCallback_2(
            function(a1_2) -- Line: 227; upvalues: a1 (val), u148 (val)
                a1.onOpenChat(a1_2, if u148.query == "" then nil else "search_results")
            end,
            v12
        )
    end

    local hasCompletedFocusedRefresh = u148.hasCompletedFocusedRefresh

    if hasCompletedFocusedRefresh then
        hasCompletedFocusedRefresh = false

        if u148.sessionListStatus == "Ready" then
            hasCompletedFocusedRefresh = false

            if u148.sessionCount == 0 then
                hasCompletedFocusedRefresh = v8 == ""
            end
        end
    end

    local useEffect = React.useEffect
    local v13 = {hasCompletedFocusedRefresh, u174, u53, a1.autoOpenNewGame}

    useEffect(
        function()
            -- Line: 237
            -- upvalues: a1 (val), u53 (val), hasCompletedFocusedRefresh (val), u61 (val), u174 (val)
            -- upvalues: FFlagBuildExperienceEventContextTelemetry (upval)
            if a1.autoOpenNewGame ~= false
                and u53
                and hasCompletedFocusedRefresh
                and not u61.current then
                u174(if not FFlagBuildExperienceEventContextTelemetry then nil else "auto_new_game")
            end
        end,
        v13
    )

    local None = if not FFlagBuildExperienceMyCreationsLongPressMenu then
        nil
    else
        if a1.onOpenConfigurationPage == nil then nil else ListItemInputType.None
    local useCallback_3 = React.useCallback
    local v14 = {u148.isLoadingMore}
    local v15 = useCallback_3(
        function() -- Line: 261; upvalues: u148 (val), React (upval), ExperienceResultsLoadingSkeleton (upval)
            if not u148.isLoadingMore then
                return nil
            end

            return React.createElement(
                ExperienceResultsLoadingSkeleton,
                {LayoutOrder = 1, index = 1, testIdPrefix = "MyCreationsTab"}
            )
        end,
        v14
    )

    if not FFlagBuildExperienceMyCreationsCreateGameButton then
        v2 = {buildWithAI, u174, newGame, None}
        v13 = React.useMemo(
            function()
                -- Line: 274
                -- upvalues: React (upval), List (upval), IconName (upval), newGame (val), buildWithAI (val)
                -- upvalues: u89 (upval), u174 (val), None (val)
                return {
                    CreateRow = React.createElement(
                        List.Item,
                        {
                            LayoutOrder = 1,
                            leading = IconName.PlusLarge,
                            title = newGame,
                            description = buildWithAI,
                            testId = u89,
                            onActivated = u174,
                            input = None,
                        }
                    ),
                }
            end,
            v2
        )
    else
        v13 = nil
    end

    if FFlagBuildUpdatedSearchUXForGA then
        if not hasDisplayedResult or hasPendingSummary or #displayedItems ~= 0 then
            v2 = {}
            createElement_6 = React.createElement
            v3 = {firstResultLayoutOrder = 2, testIdPrefix = "MyCreationsTab", items = items}
            v3.hasDisplayedItems = #displayedItems > 0
            v3.hasDisplayedResult = hasDisplayedResult
            v3.hasPendingSummary = hasPendingSummary
            v3.listStatus = listStatus
            v3.failedLoadMore = failedLoadMore
            v3.retryLoadMore = retryLoadMore
            v3.loadError = loadError
            v3.onOpenChat = if not FFlagBuildUpdatedSearchUXForGA then
                a1.onOpenChat
            else
                if not FFlagBuildExperienceEventContextTelemetry then a1.onOpenChat else v1
            v3.onRowOpened = u148.acknowledgeGame
            v3.onOpenConfigurationPage = a1.onOpenConfigurationPage
            v3.leadingItems = v13
            v2.ExperienceList = createElement_6(ExperienceResultsList, v3)
        else
            v2 = {
                EmptyContent = React.createElement(
                    View,
                    {tag = "col size-full"},
                    {
                        CreateList = if FFlagBuildExperienceMyCreationsCreateGameButton then
                            nil
                        else
                            if not FFlagBuildUpdatedSearchUXForGA or not v7 then
                                React.createElement(
                                    List.Root,
                                    {
                                        LayoutOrder = 1,
                                        hasDivider = false,
                                        isContained = {isContained = false, hasMargin = false},
                                        size = InputSize.Large,
                                    },
                                    {
                                        CreateRow = React.createElement(
                                            List.Item,
                                            {
                                                LayoutOrder = 1,
                                                leading = IconName.PlusLarge,
                                                title = newGame,
                                                description = buildWithAI,
                                                testId = u89,
                                                onActivated = u174,
                                                input = None,
                                            }
                                        ),
                                    }
                                )
                            else
                                nil,
                        EmptyState = React.createElement(
                            View,
                            {
                                LayoutOrder = 2,
                                tag = "col align-x-center align-y-center fill size-full-0 padding-large",
                                testId = "MyCreationsTab.Empty",
                            },
                            {
                                Content = React.createElement(
                                    BuildEmptyState,
                                    {
                                        message = if not FFlagBuildUpdatedSearchUXForGA then
                                            if not FFlagBuildWithGroups then nil else noGames
                                        else
                                            if u148.query == "" then
                                                if not FFlagBuildWithGroups then nil else noGames
                                            else
                                                v4.noSearchResults,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        end

        v14 = v2
    elseif v6 then
        v14 = {
            SearchEmptyState = React.createElement(
                SearchEmptyState,
                {testId = "MyCreationsTab.SearchEmptyState"}
            ),
        }
    else
        if not hasDisplayedResult or hasPendingSummary or #displayedItems ~= 0 then
            v2 = {}
            createElement_6 = React.createElement
            v3 = {firstResultLayoutOrder = 2, testIdPrefix = "MyCreationsTab", items = items}
            v3.hasDisplayedItems = #displayedItems > 0
            v3.hasDisplayedResult = hasDisplayedResult
            v3.hasPendingSummary = hasPendingSummary
            v3.listStatus = listStatus
            v3.failedLoadMore = failedLoadMore
            v3.retryLoadMore = retryLoadMore
            v3.loadError = loadError
            v3.onOpenChat = if not FFlagBuildUpdatedSearchUXForGA then
                a1.onOpenChat
            else
                if not FFlagBuildExperienceEventContextTelemetry then a1.onOpenChat else v1
            v3.onRowOpened = u148.acknowledgeGame
            v3.onOpenConfigurationPage = a1.onOpenConfigurationPage
            v3.leadingItems = v13
            v2.ExperienceList = createElement_6(ExperienceResultsList, v3)
        else
            v2 = {
                EmptyContent = React.createElement(
                    View,
                    {tag = "col size-full"},
                    {
                        CreateList = if FFlagBuildExperienceMyCreationsCreateGameButton then
                            nil
                        else
                            if not FFlagBuildUpdatedSearchUXForGA or not v7 then
                                React.createElement(
                                    List.Root,
                                    {
                                        LayoutOrder = 1,
                                        hasDivider = false,
                                        isContained = {isContained = false, hasMargin = false},
                                        size = InputSize.Large,
                                    },
                                    {
                                        CreateRow = React.createElement(
                                            List.Item,
                                            {
                                                LayoutOrder = 1,
                                                leading = IconName.PlusLarge,
                                                title = newGame,
                                                description = buildWithAI,
                                                testId = u89,
                                                onActivated = u174,
                                                input = None,
                                            }
                                        ),
                                    }
                                )
                            else
                                nil,
                        EmptyState = React.createElement(
                            View,
                            {
                                LayoutOrder = 2,
                                tag = "col align-x-center align-y-center fill size-full-0 padding-large",
                                testId = "MyCreationsTab.Empty",
                            },
                            {
                                Content = React.createElement(
                                    BuildEmptyState,
                                    {
                                        message = if not FFlagBuildUpdatedSearchUXForGA then
                                            if not FFlagBuildWithGroups then nil else noGames
                                        else
                                            if u148.query == "" then
                                                if not FFlagBuildWithGroups then nil else noGames
                                            else
                                                v4.noSearchResults,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        end

        v14 = v2
    end

    v2 = React.createElement(
        View,
        {tag = "composition-content-body col size-full-0 auto-y", testId = "MyCreationsTab.ContentBody"},
        v14
    )
    local createElement_7 = React.createElement
    v3 = {usesBuilderIcon = true}
    v3.refresh = refresh
    v3.ref = v5
    v3.onCanvasPositionChangedCallback = loadMoreIfNeeded
    v3.onCanvasSizeChangedCallback = loadMoreIfNeeded
    v3.createFooter = v15
    v3.scrollingElementProps = {
        LayoutOrder = if FFlagBuildExperienceMyCreationsCreateGameButton then
            1
        else
            if not FFlagBuildWithGroups then a1.LayoutOrder else 1,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ScrollBarThickness = 0,
        CanvasSize = UDim2.new(1, 0, 1, 1),
        AutomaticCanvasSize = Enum.AutomaticSize.XY,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        [React.Tag] = "fill",
    }
    local v16 = {}
    local v17 = {ContentBody = v2}
    v16.ContentLayout = React.createElement(
        View,
        {
            testId = "MyCreationsTab.ContentLayout",
            tag = {["composition-layout-detail"] = true, ["size-full-0 auto-y"] = true},
        },
        v17
    )
    local v18 = createElement_7(RefreshScrollingFrame, v3, v16)
    local v19 = if not FFlagBuildWithGroups then
        nil
    else
        React.createElement(
            MyCreationsFilterContainer,
            {
                LayoutOrder = 0,
                filterStore = filterStore,
                creatorGroupsStore = a1.creatorGroupsStore,
            }
        )

    if not FFlagBuildExperienceMyCreationsCreateGameButton then
        if v19 == nil then
            return v18
        end

        return React.createElement(
            View,
            {tag = "col fill size-full", LayoutOrder = a1.LayoutOrder},
            {
                Filter = if FFlagBuildUpdatedSearchUXForGA then v19 else if not v7 then v19 else nil,
                Results = v18,
            }
        )
    end

    v3 = React.createElement(
        View,
        {tag = "composition-content-body col size-full-0 auto-y padding-y-medium"},
        {
            CreateGameButton = React.createElement(
                Button,
                {
                    testId = "MyCreationsTab.CreateGameButton",
                    text = createNewGame,
                    onActivated = u174,
                    variant = ButtonVariant.Emphasis,
                    size = InputSize.Medium,
                    width = UDim.new(1, 0),
                }
            ),
        }
    )
    local createElement_13 = React.createElement
    local v20 = {tag = "col fill size-full", LayoutOrder = a1.LayoutOrder}
    local v21 = {
        Filter = if FFlagBuildUpdatedSearchUXForGA then v19 else if not v7 then v19 else nil,
        Results = v18,
    }
    v21.CreateGameFooter = if not v7 then
        React.createElement(
            View,
            {
                LayoutOrder = 2,
                testId = "MyCreationsTab.CreateGameLayout",
                tag = {["composition-layout-detail"] = true, ["size-full-0 auto-y"] = true},
            },
            {CreateGameBody = v3}
        )
    else
        nil

    return createElement_13(View, v20, v21)
end