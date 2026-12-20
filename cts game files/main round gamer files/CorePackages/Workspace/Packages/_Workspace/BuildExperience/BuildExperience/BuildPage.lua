-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.BuildPage
-- Decompile time: 103.40 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local prepareBuildModelSelectionTarget = require(BuildExperience.Chat.prepareBuildModelSelectionTarget)
local GetBuildModelSelectionStore = require(BuildExperience.Stores.GetBuildModelSelectionStore)
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local Loading = Foundation.Loading
local OverlayProvider = Foundation.OverlayProvider
local View = Foundation.View
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local useNavigationFocus = Navigation.useNavigationFocus
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local SignalsReact = require(Parent.SignalsReact)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local BuildPageHeader = require(script.Parent.Components.BuildPageHeader.BuildPageHeader)
local BuildChatPage = require(script.Parent.Components.BuildChatPage.BuildChatPage)
local ChatSheet = require(script.Parent.Components.ChatSheet.ChatSheet)
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local openLibrary = require(script.Parent.utils.openLibrary)
local SearchPageContainer = require(script.Parent.Components.SearchPage.SearchPageContainer)
local SearchEmptyState = require(script.Parent.Components.SearchEmptyState.SearchEmptyState)
local SubagentStatus = require(script.Parent.Components.SubagentStatus)
local MyCreationsTab = require(script.Parent.Components.MyCreationsTab.MyCreationsTab)
local ExperienceResultsList = require(script.Parent.Components.MyCreationsTab.ExperienceResultsList)
local ExperienceResultsLoadingSkeleton = require(script.Parent.Components.MyCreationsTab.ExperienceResultsLoadingSkeleton)
local useMyCreationsResults = require(script.Parent.Components.MyCreationsTab.useMyCreationsResults)
local BuildOverflowMenuScreens = require(script.Parent.Components.BuildPillMenu.BuildOverflowMenuScreens)
local FFlagBuildExperienceMonetizationNativeUI = require(script.Parent.Flags.FFlagBuildExperienceMonetizationNativeUI)
local OverflowMenuPageShell = require(script.Parent.Components.BuildPillMenu.OverflowMenuPageShell)
local PrivateInvitesPickerHost = require(script.Parent.Components.PrivateInvitesPicker.PrivateInvitesPickerHost)
local CreatorCreditPageContainer = require(script.Parent.Components.CreatorCreditSheet.CreatorCreditPageContainer)
local CreatorCreditBalanceChipContainer = require(script.Parent.Components.CreatorCreditSheet.CreatorCreditBalanceChip.CreatorCreditBalanceChipContainer)
local AdsStatsView = require(script.Parent.Components.Ads.AdsStatsView)
local useAdsStatsPageViewModel = require(script.Parent.Components.Ads.useAdsStatsPageViewModel)
local AdsManagerMenuButton = require(script.Parent.Components.Ads.AdsManagerMenuButton)
local AdCampaignCreatedToast = require(script.Parent.Components.Ads.AdCampaignCreatedToast)

require(script.Parent.Chat.chatTypes)

local useSessionSummary = require(script.Parent.Chat.useSessionSummary)
local useScrollPerformanceTracker = require(script.Parent.Telemetry.useScrollPerformanceTracker)
local u235 = {0.5, 1}
local FFlagBuildAdUpsell = require(script.Parent.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperienceSuggestedContentRating = require(script.Parent.Flags.FFlagBuildExperienceSuggestedContentRating)
local FFlagBuildInspirationTab = require(script.Parent.Flags.FFlagBuildInspirationTab)
local FFlagBuildChatCardCarousel = require(script.Parent.Flags.FFlagBuildChatCardCarousel)
local FFlagEnableBuildAdPromotion = require(script.Parent.Flags.FFlagEnableBuildAdPromotion)

require(script.Parent.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)

local GetBuildExperienceRefreshStore = require(script.Parent.Stores.GetBuildExperienceRefreshStore)
local GetSearchQueryStore = require(script.Parent.Stores.GetSearchQueryStore)

require(script.Parent.Stores.GetSearchQueryStore.createSearchQueryStore)

local BuildNavigationParams = require(script.Parent.utils.BuildNavigationParams)
local resumeBuildChat = require(script.Parent.utils.resumeBuildChat)
local useBuildPageLayout = require(script.Parent.utils.useBuildPageLayout)
local useManageBuildNavBarVisibility = require(script.Parent.utils.useManageBuildNavBarVisibility)
local useOnScreenKeyboardVisible = require(script.Parent.utils.useOnScreenKeyboardVisible)
local FFlagBuildPublishNavigationSheet = require(script.Parent.Flags.FFlagBuildPublishNavigationSheet)
local FFlagBuildPublishSheetReturnOnBack = require(script.Parent.Flags.FFlagBuildPublishSheetReturnOnBack)
local FFlagBuildExperiencePrivateInvites = require(script.Parent.Flags.FFlagBuildExperiencePrivateInvites)
local FFlagBuildExperienceEventContextTelemetry = require(script.Parent.Flags.FFlagBuildExperienceEventContextTelemetry)
local FFlagBuildExperienceFTUXLandingCard = require(script.Parent.Flags.FFlagBuildExperienceFTUXLandingCard)
local GetBuildUserHistoryStore = require(script.Parent.Stores.GetBuildUserHistoryStore)
local FFlagBuildExperienceMyCreationsLongPressMenu = require(script.Parent.Flags.FFlagBuildExperienceMyCreationsLongPressMenu)
local FFlagBuildExperiencePreviewsTab = require(script.Parent.Flags.FFlagBuildExperiencePreviewsTab)
local FFlagBuildExperienceStepList = require(script.Parent.Flags.FFlagBuildExperienceStepList)
local FFlagBuildUpdatedSearchUXForGA = require(script.Parent.Flags.FFlagBuildUpdatedSearchUXForGA)
local GetBuildHomeTabStore = if not FFlagBuildExperiencePreviewsTab then
    nil
else
    require(script.Parent.Stores.GetBuildHomeTabStore)
local useThemeBackground = require(Parent.ThemeBackground).useThemeBackground
local FFlagBuildWithGroups = require(script.Parent.Flags.FFlagBuildWithGroups)
local BuildHomeTabsContainer = if not FFlagBuildExperiencePreviewsTab then
    nil
else
    require(script.Parent.Components.BuildHomeTabs.BuildHomeTabsContainer)
local BUILD_HOME_TAB = if not FFlagBuildInspirationTab then
    nil
else
    require(script.Parent.Stores.GetBuildHomeTabStore.createBuildHomeTabStore).BUILD_HOME_TAB
local BuildInspirationConstants = if not FFlagBuildInspirationTab then
    nil
else
    require(script.Parent.Inspiration.BuildInspirationConstants)
local BuildInspirationSeeMorePage = if not FFlagBuildInspirationTab then
    nil
else
    require(script.Parent.Inspiration.BuildInspirationSeeMorePage)
local registerBuildSduiActions = if not FFlagBuildInspirationTab then
    nil
else
    require(script.Parent.registerBuildSduiActions)
local FFlagEnableBuildTabOverride = SharedFlags.FFlagEnableBuildTabOverride
local FFlagBuildExperienceHomeTelemetry = require(script.Parent.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildExperienceAnalytics = SharedFlags.FFlagBuildExperienceAnalytics
local FFlagBuildExperienceHideNavBarOnSubPages = SharedFlags.FFlagBuildExperienceHideNavBarOnSubPages
local FFlagBuildExperienceChatOpenTelemetry = require(script.Parent.Flags.FFlagBuildExperienceChatOpenTelemetry)
local FFlagBuildExperienceChatOpenId = require(script.Parent.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperiencePageImpressions = require(script.Parent.Flags.FFlagBuildExperiencePageImpressions)
local useBuildPageImpression = require(BuildExperience.Telemetry.useBuildPageImpression)
local getCreatorCreditUsageImpressionParameters = require(BuildExperience.Telemetry.getCreatorCreditUsageImpressionParameters)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local GetAdsCampaignDeepLinkStore = require(BuildExperience.Stores.GetAdsCampaignDeepLinkStore)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceUnreadMetrics = require(BuildExperience.Flags.FFlagBuildExperienceUnreadMetrics)
local u524 = FFlagBuildAdUpsell or FFlagBuildExperienceMonetizationNativeUI
local u525 = not FFlagEnableBuildTabOverride
local BuildEligibilityDialog = require(script.Parent.Components.BuildEligibilityDialog)
local useBuildPageEligibility = require(script.Parent.useBuildPageEligibility)
local BuildComingSoonView = require(script.Parent.Components.BuildComingSoon.BuildComingSoonView)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local FFlagBuildComingSoon = require(script.Parent.Flags.FFlagBuildComingSoon)
local PublishSheetController = if not FFlagBuildPublishNavigationSheet then
    nil
else
    require(script.Parent.Components.PublishSheet.PublishSheetController)
local useTTINavigationTracking = require(Parent.TTINavigationTracking).useTTINavigationTracking

if FFlagBuildExperienceUnreadMetrics then
    require(BuildExperience.Telemetry.registerUnreadStoreReporter)()
end

local u601 = CreatorAgentChat.FFlagBuildExperienceGameListLiveHeader and FFlagBuildExperienceStepList
local u602 = {
    BuildSearch = "BuildSearch",
    BuildAgents = "BuildAgents",
    BuildAgentDetails = "BuildAgentDetails",
    BuildCreatorCredit = "BuildCreatorCredit",
    BuildGetUsers = "BuildGetUsers",
    BuildHome = BuildNavigationParams.BUILD_HOME_SCREEN,
    BuildChat = BuildNavigationParams.BUILD_CHAT_SCREEN,
}
u602.BuildInspirationSeeMore = if not FFlagBuildInspirationTab then
    nil
else
    BuildInspirationConstants.SeeMoreScreen

local function shouldShowSearchEmptyState(a1, a2) -- Line: 186; types: a1: string, a2: table
    local isSettledNoResults = true

    if a1 ~= "" then
        isSettledNoResults = true

        if a1 == a2.query then
            isSettledNoResults = a2.isSettledNoResults
        end
    end

    return isSettledNoResults
end

local function findGroup(a1, a2) -- Line: 208; types: a2: string?
    if a1 ~= nil and a2 ~= nil then
        for i, j in a1.groups do
            if j.name == a2 then
                return j
            end
        end

        return nil
    end

    return nil
end

local function useLiveSubagentTaskState(a1)
    -- Line: 222
    -- upvalues: BuildNavigationParams (val), CreatorAgentChat (val), FFlagBuildExperienceModelPicker (val)
    -- upvalues: SignalsReact (val), LocalUserIdStore (val), React (val), useSessionSummary (val)
    local u4 = BuildNavigationParams.getTarget(a1)
    assert(u4 ~= nil, "Agent pages require a build target")

    local u13 = CreatorAgentChat.getCreatorAgentChatStore()
    local v1 = nil

    if FFlagBuildExperienceModelPicker then
        v1 = SignalsReact.useSignalState(LocalUserIdStore.getCurrentUserId)
    end

    local useMemo = React.useMemo
    local v2 = {u13, u4.universeId, u4.placeId, u4.sessionId, v1}
    v2 = useSessionSummary(
        (useMemo(
            function() -- Line: 231; upvalues: u13 (val), u4 (val)
                return u13.getSessionForProject(u4.universeId, u4.placeId, u4.sessionId)
            end,
            v2
        ))
    ).subagentTaskState
        or BuildNavigationParams.getSubagentTaskState(a1)

    return v2
end

local function useOpenBuildChat(a1, a2)
    -- Line: 239
    -- upvalues: React (val), FFlagBuildExperienceModelPicker (val), prepareBuildModelSelectionTarget (val)
    -- upvalues: FFlagBuildExperienceChatOpenId (val), FFlagBuildExperienceChatOpenTelemetry (val)
    -- upvalues: sendBuildExperienceEvent (val), FFlagBuildExperienceEventContextTelemetry (val), u602 (val)
    -- types: a2: string?
    return React.useCallback(
        function(a1_2, a2_2)
            -- Line: 240
            -- upvalues: FFlagBuildExperienceModelPicker (upval), prepareBuildModelSelectionTarget (upval)
            -- upvalues: FFlagBuildExperienceChatOpenId (upval), FFlagBuildExperienceChatOpenTelemetry (upval)
            -- upvalues: sendBuildExperienceEvent (upval), FFlagBuildExperienceEventContextTelemetry (upval), a2 (val)
            -- upvalues: a1 (val), u602 (upval)
            -- types: a2_2: string?
            if FFlagBuildExperienceModelPicker then
                a1_2 = prepareBuildModelSelectionTarget(a1_2)
            end

            if FFlagBuildExperienceChatOpenId then
                a1_2 = table.clone(a1_2)
                a1_2.chatOpenId = (game:GetService("HttpService")):GenerateGUID(false)
            end

            if FFlagBuildExperienceChatOpenTelemetry then
                sendBuildExperienceEvent(
                    "CHAT_OPEN",
                    {
                        universeId = a1_2.universeId,
                        placeId = a1_2.placeId,
                        conversationId = if not FFlagBuildExperienceEventContextTelemetry then nil else a1_2.sessionId,
                        chatOpenId = a1_2.chatOpenId,
                    },
                    {
                        isNewGame = tostring(a1_2.isNewGameTarget == true),
                        context = if not FFlagBuildExperienceEventContextTelemetry then nil else a2_2 or a2,
                    }
                )
            end

            a1.navigate(
                u602.BuildChat,
                {target = a1_2}
            )
        end,
        {a1, if not FFlagBuildExperienceEventContextTelemetry then nil else a2}
    )
end

local function useHomeConfigurationPages(a1)
    -- Line: 274
    -- upvalues: React (val), FFlagBuildPublishNavigationSheet (val), BuildOverflowMenuScreens (val)
    local v1, u5 = React.useState(nil)
    local v2, u10 = React.useState(false)
    local v3 = React.useCallback(
        function() -- Line: 277; upvalues: u10 (val)
            u10(false)
        end,
        {}
    )
    local v4 = {a1}
    local v5 = React.useCallback(
        function(a1_2, a2) -- Line: 280; upvalues: a1 (val); types: a1_2: string
            a1.navigate(
                a1_2,
                {target = a2}
            )
        end,
        v4
    )
    local v6 = {a1}

    return {
        onOpenConfigurationPage = React.useCallback(
            function(a1_2, a2)
                -- Line: 285
                -- upvalues: FFlagBuildPublishNavigationSheet (upval), u5 (val), u10 (val)
                -- upvalues: BuildOverflowMenuScreens (upval), a1 (val)
                if FFlagBuildPublishNavigationSheet and a1_2 == "publish" then
                    u5(a2)
                    u10(true)

                    return
                end

                local v1 = BuildOverflowMenuScreens.SCREEN_BY_PAGE[a1_2]

                if v1 == nil then
                    return
                end

                a1.navigate(
                    v1,
                    {target = a2}
                )
            end,
            v6
        ),
        publishSheetTarget = v1,
        isPublishSheetOpen = v2,
        onClosePublishSheet = v3,
        navigateToPublishSubPage = v5,
    }
end

local function BuildHomeScreen(a1)
    -- Line: 352
    -- upvalues: useBuildPageLayout (val), useNavigationFocus (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: useOpenBuildChat (val), FFlagBuildExperienceEventContextTelemetry (val)
    -- upvalues: FFlagBuildExperienceMyCreationsLongPressMenu (val), useHomeConfigurationPages (val)
    -- upvalues: useThemeBackground (val), FFlagBuildExperienceFTUXLandingCard (val), React (val)
    -- upvalues: GetBuildUserHistoryStore (val), FFlagBuildAdUpsell (val), GetAdsCampaignDeepLinkStore (val)
    -- upvalues: sendBuildExperienceEvent (val), resumeBuildChat (val), GetSearchQueryStore (val)
    -- upvalues: FFlagBuildUpdatedSearchUXForGA (val), u601 (val), FFlagBuildExperiencePreviewsTab (val)
    -- upvalues: GetBuildHomeTabStore (val), FFlagBuildExperienceHomeTelemetry (val), u602 (val)
    -- upvalues: FFlagBuildInspirationTab (val), BUILD_HOME_TAB (val), MyCreationsTab (val)
    -- upvalues: FullscreenPageWithSafeArea (val), View (val), BuildPageHeader (val), BuildHomeTabsContainer (val)
    -- upvalues: FFlagBuildPublishNavigationSheet (val), PublishSheetController (val)
    -- upvalues: FFlagBuildPublishSheetReturnOnBack (val)
    -- types: a1: table
    local v1
    local screenProps = a1.screenProps

    if not screenProps then
        screenProps = {}
    end

    local navigation = a1.navigation
    local v2 = useBuildPageLayout()
    local v3 = useNavigationFocus()
    local tokens = v2.tokens
    local fallbackExperienceName = useLocalization({fallbackExperienceName = LocalizationStrings.BUILD_ASSISTANT_FALLBACK_NAME}).fallbackExperienceName
    local u24 = useOpenBuildChat(navigation, if not FFlagBuildExperienceEventContextTelemetry then nil else "my_creations")
    local v4 = nil

    if FFlagBuildExperienceMyCreationsLongPressMenu then
        v4 = useHomeConfigurationPages(navigation)
    end

    local publishSheetTarget = if v4 == nil then nil else v4.publishSheetTarget
    local v5 = useThemeBackground() ~= nil

    if FFlagBuildExperienceFTUXLandingCard then
        React.useEffect(
            function() -- Line: 374; upvalues: GetBuildUserHistoryStore (upval)
                GetBuildUserHistoryStore().refresh()
            end,
            {}
        )
    end

    local useEffect_2 = React.useEffect
    local v6 = {}
    local universeId = screenProps.universeId
    local sessionId = screenProps.sessionId
    local resumeRequestId = screenProps.resumeRequestId
    local adsCampaignIntent = if not FFlagBuildAdUpsell then nil else screenProps.adsCampaignIntent
    v6[1] = u24
    v6[2] = universeId
    v6[3] = sessionId
    v6[4] = resumeRequestId
    v6[5] = adsCampaignIntent
    v6[6] = screenProps.creatorAgentChatStore
    v6[7] = screenProps.configurationStore
    v6[8] = fallbackExperienceName

    useEffect_2(
        function()
            -- Line: 380
            -- upvalues: FFlagBuildAdUpsell (upval), GetAdsCampaignDeepLinkStore (upval), screenProps (val)
            -- upvalues: sendBuildExperienceEvent (upval), resumeBuildChat (upval), fallbackExperienceName (val)
            -- upvalues: FFlagBuildExperienceEventContextTelemetry (upval), u24 (val)
            if FFlagBuildAdUpsell then
                local v1 = GetAdsCampaignDeepLinkStore(false)

                if not screenProps.resumeRequestId then
                    local v2 = v1.getRequest(false)

                    if v2 ~= nil then
                        v1.finish(v2.id)
                    end
                else
                    local universeId = if not screenProps.adsCampaignIntent then
                        nil
                    else
                        screenProps.universeId

                    if v1.begin(screenProps.resumeRequestId, universeId) and universeId ~= nil then
                        sendBuildExperienceEvent(
                            "AD_CAMPAIGN_DEEP_LINK_RECEIVED",
                            {universeId = screenProps.universeId},
                            {requestId = screenProps.resumeRequestId}
                        )
                    end
                end
            end

            return resumeBuildChat({
                universeId = screenProps.universeId,
                sessionId = screenProps.sessionId,
                creatorAgentChatStore = screenProps.creatorAgentChatStore,
                configurationStore = screenProps.configurationStore,
                fallbackExperienceName = fallbackExperienceName,
                onOpenChat = if not FFlagBuildExperienceEventContextTelemetry then
                    u24
                else
                    function(a1) -- Line: 405; upvalues: u24 (upval)
                        u24(a1, "deep_link")
                    end,
            })
        end,
        v6
    )

    local searchQueryStore = screenProps.searchQueryStore

    if not searchQueryStore then
        searchQueryStore = GetSearchQueryStore()
    end

    local v7 = if FFlagBuildUpdatedSearchUXForGA then
        if not FFlagBuildExperiencePreviewsTab then
            nil
        else
            GetBuildHomeTabStore().useTab() == "Games"
    else
        if not u601 then
            nil
        else
            if not FFlagBuildExperiencePreviewsTab then
                nil
            else
                GetBuildHomeTabStore().useTab() == "Games"
    local v8 = {navigation, searchQueryStore}
    v6 = React.useCallback(
        function()
            -- Line: 431
            -- upvalues: searchQueryStore (val), FFlagBuildExperienceHomeTelemetry (upval)
            -- upvalues: sendBuildExperienceEvent (upval), FFlagBuildUpdatedSearchUXForGA (upval), navigation (val)
            -- upvalues: u602 (upval)
            local v1 = searchQueryStore

            if FFlagBuildExperienceHomeTelemetry then
                sendBuildExperienceEvent(
                    "SEARCH_OPEN",
                    {},
                    {context = "home_header"}
                )
            end

            v1.beginSearch()

            if not FFlagBuildUpdatedSearchUXForGA then
                navigation.navigate(
                    u602.BuildSearch,
                    {searchQueryStore = v1}
                )
            end
        end,
        v8
    )
    local v9 = true
    v8 = nil

    if FFlagBuildInspirationTab then
        v9 = GetBuildHomeTabStore().useTab() == BUILD_HOME_TAB.Games
        v1 = {navigation}
        v8 = React.useCallback(
            function(a1) -- Line: 454; upvalues: navigation (val), u602 (upval); types: a1: string
                navigation.navigate(
                    u602.BuildInspirationSeeMore,
                    {sort = a1}
                )
            end,
            v1
        )
    end

    local createElement = React.createElement
    v1 = {
        LayoutOrder = 3,
        creatorAgentChatStore = screenProps.creatorAgentChatStore,
        configurationStore = screenProps.configurationStore,
        searchStore = screenProps.searchStore,
        searchQueryStore = screenProps.searchQueryStore,
        isActiveTab = v7,
        isFocused = v3,
    }
    local v10 = false

    if screenProps.universeId == nil then
        v10 = false

        if screenProps.sessionId == nil then
            v10 = v9
        end
    end

    v1.autoOpenNewGame = v10
    v1.onOpenChat = u24
    v1.onOpenConfigurationPage = if v4 == nil then nil else v4.onOpenConfigurationPage
    local v11 = createElement(MyCreationsTab, v1)
    local createElement_2 = React.createElement
    v10 = {includeStatusBar = true}
    v10.BackgroundColor3 = tokens.Color.Surface.Surface_0.Color3
    v10.BackgroundTransparency = if not v5 then
        tokens.Color.Surface.Surface_0.Transparency
    else
        1
    v10.includeBottomBar = v2.shouldIncludeBottomBar
    local v12 = {}
    local createElement_3 = React.createElement
    local v13 = {
        Header = React.createElement(
            BuildPageHeader,
            {
                LayoutOrder = 1,
                height = v2.topBarHeight,
                isFocused = if not FFlagBuildUpdatedSearchUXForGA then nil else v3,
                searchQueryStore = searchQueryStore,
                onOpenSearch = v6,
            }
        ),
    }
    v13.Content = React.createElement(
        View,
        {LayoutOrder = 2, ZIndex = 4, tag = "col align-x-center fill gap-small size-full-0"},
        {
            MyCreations = if not FFlagBuildExperiencePreviewsTab then
                v11
            else
                React.createElement(
                    BuildHomeTabsContainer,
                    {
                        LayoutOrder = 3,
                        gamesContent = v11,
                        isFocused = v3,
                        searchStore = screenProps.searchStore,
                        searchQueryStore = searchQueryStore,
                        onOpenChat = if not FFlagBuildInspirationTab then nil else u24,
                        onOpenInspirationSeeMore = v8,
                    }
                ),
        }
    )
    v12.Page = createElement_3(
        View,
        {tag = {["col align-x-center size-full"] = true, ["bg-surface-0"] = not v5}},
        v13
    )
    v12.PublishSheet = if not FFlagBuildPublishNavigationSheet
        or v4 == nil or publishSheetTarget == nil or publishSheetTarget.universeId == nil then
        nil
    else
        React.createElement(
            PublishSheetController,
            {
                isOpen = v4.isPublishSheetOpen,
                target = publishSheetTarget,
                onClose = v4.onClosePublishSheet,
                navigateToSubPage = v4.navigateToPublishSubPage,
                isCovered = if not FFlagBuildPublishSheetReturnOnBack then nil else not v3,
            }
        )

    return createElement_2(FullscreenPageWithSafeArea, v10, v12)
end

local function BuildSearchResults(a1)
    -- Line: 544
    -- upvalues: React (val), SearchEmptyState (val), ExperienceResultsList (val)
    -- types: a1: table
    local showEmptyState
    local v1 = a1.searchQueryStore.useDraftQuery()
    local current = a1.closingSnapshot.current
    local results = if current == nil then a1.results else current.results

    if current == nil then
        showEmptyState = true

        if v1 ~= "" then
            showEmptyState = true

            if v1 == results.query then
                showEmptyState = results.isSettledNoResults
            end
        end
    else
        showEmptyState = current.showEmptyState
    end

    if showEmptyState then
        return React.createElement(
            SearchEmptyState,
            {testId = "SearchPage.EmptyState"}
        )
    end

    return React.createElement(
        ExperienceResultsList,
        {
            testIdPrefix = "SearchPage",
            items = results.items,
            hasDisplayedItems = #results.displayedItems > 0,
            hasDisplayedResult = results.hasDisplayedResult,
            hasPendingSummary = results.hasPendingSummary,
            listStatus = results.listStatus,
            failedLoadMore = results.failedLoadMore,
            retryLoadMore = results.retryLoadMore,
            loadError = results.loadError,
            onOpenChat = a1.onOpenChat,
            onRowOpened = results.acknowledgeGame,
        }
    )
end

local v1 = {}
local v2 = {}
local BuildHome = u602.BuildHome
v2[BuildHome] = {
    screen = if not FFlagBuildComingSoon then
        BuildHomeScreen
    else
        function(a1)
            -- Line: 527
            -- upvalues: UniversalAppPolicy (val), React (val), BuildComingSoonView (val), BuildHomeScreen (val)
            -- types: a1: table
            if UniversalAppPolicy.useAppPolicy(function(a1) -- Line: 528
                return a1.getCanViewBuildComingSoon()
            end) then
                return React.createElement(BuildComingSoonView)
            end

            return React.createElement(BuildHomeScreen, a1)
        end,
}
local v3 = {}
v3[u602.BuildChat] = {
    screen = function(a1)
        -- Line: 664
        -- upvalues: BuildNavigationParams (val), FFlagBuildExperienceAnalytics (val)
        -- upvalues: GetBuildExperienceRefreshStore (val), useBuildPageLayout (val), u524 (val)
        -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), FFlagBuildPublishSheetReturnOnBack (val)
        -- upvalues: FFlagBuildExperienceComposerDictation (val), FFlagBuildExperienceSuggestedContentRating (val)
        -- upvalues: FFlagBuildChatCardCarousel (val), useNavigationFocus (val), useOnScreenKeyboardVisible (val)
        -- upvalues: React (val), FFlagBuildExperienceModelPicker (val), SignalsReact (val), LocalUserIdStore (val)
        -- upvalues: prepareBuildModelSelectionTarget (val), GetBuildModelSelectionStore (val)
        -- upvalues: FFlagBuildWithGroups (val), FFlagBuildExperiencePreviewsTab (val), GetBuildHomeTabStore (val)
        -- upvalues: FFlagBuildPublishNavigationSheet (val), BuildOverflowMenuScreens (val)
        -- upvalues: FFlagBuildExperienceLibrary (val), openLibrary (val), FFlagBuildExperiencePrivateInvites (val)
        -- upvalues: u602 (val), FFlagEnableBuildAdPromotion (val), BuildChatPage (val)
        -- upvalues: FullscreenPageWithSafeArea (val), PrivateInvitesPickerHost (val), PublishSheetController (val)
        -- types: a1: table
        local v1, v2, v3, v4
        local navigation = a1.navigation
        local u5 = BuildNavigationParams.getTarget(navigation)
        local v5 = if not FFlagBuildExperienceAnalytics then
            nil
        else
            BuildNavigationParams.getInitialPrompt(navigation)
        local u13 = GetBuildExperienceRefreshStore()
        local v6 = useBuildPageLayout()
        local v7 = if u524 then
            useNavigationFocus()
        else
            if FFlagBuildExperienceAdsAndRobuxTelemetry then
                useNavigationFocus()
            else
                if FFlagBuildPublishSheetReturnOnBack then
                    useNavigationFocus()
                else
                    if FFlagBuildExperienceComposerDictation then
                        useNavigationFocus()
                    else
                        if FFlagBuildExperienceSuggestedContentRating then
                            useNavigationFocus()
                        else
                            if not FFlagBuildChatCardCarousel then true else useNavigationFocus()
        local v8 = useOnScreenKeyboardVisible()
        local v9, u31 = React.useState(false)
        local v10, u36 = React.useState(false)

        if FFlagBuildExperienceModelPicker then
            local u42 = SignalsReact.useSignalState(LocalUserIdStore.getCurrentUserId)
            v1 = {u42, u5, navigation}

            React.useLayoutEffect(
                function()
                    -- Line: 689
                    -- upvalues: u5 (val), u42 (val), prepareBuildModelSelectionTarget (upval), navigation (val)
                    if u5 ~= nil then
                        local v1 = tonumber(u42) or 0

                        if v1 > 0 then
                            v1 = prepareBuildModelSelectionTarget(u5)

                            if v1 ~= u5 then
                                navigation.setParams({target = v1})
                            end
                        end
                    end
                end,
                v1
            )

            local modelSelectionDraftId = if u5 == nil then nil else u5.modelSelectionDraftId
            v2 = {modelSelectionDraftId}

            React.useEffect(
                function() -- Line: 698; upvalues: modelSelectionDraftId (val), GetBuildModelSelectionStore (upval)
                    return function()
                        -- Line: 699
                        -- upvalues: modelSelectionDraftId (upval), GetBuildModelSelectionStore (upval)
                        if modelSelectionDraftId ~= nil then
                            GetBuildModelSelectionStore(false).discardDraft(modelSelectionDraftId)
                        end
                    end
                end,
                v2
            )
        end

        local v11 = {navigation, u5}
        local v12 = React.useCallback(
            function()
                -- Line: 707
                -- upvalues: FFlagBuildWithGroups (upval), u5 (val), FFlagBuildExperiencePreviewsTab (upval)
                -- upvalues: GetBuildHomeTabStore (upval), navigation (val)
                if FFlagBuildWithGroups
                    and u5 ~= nil
                    and u5.isNewGameTarget == true
                    and u5.universeId ~= nil then
                    require(script.Parent.Stores.GetMyCreationsFilterStore)().setFilter({games = "MyGames"})

                    if FFlagBuildExperiencePreviewsTab then
                        GetBuildHomeTabStore().setTab("Games")
                    end
                end

                navigation.goBack()
            end,
            v11
        )
        local u82 = if not FFlagBuildPublishSheetReturnOnBack then nil else React.useRef(nil)
        v11 = React.useCallback(
            function() -- Line: 723; upvalues: u36 (val), FFlagBuildPublishSheetReturnOnBack (upval), u82 (val)
                u36(false)

                if FFlagBuildPublishSheetReturnOnBack then
                    local current = u82.current
                    u82.current = nil

                    if current ~= nil then
                        current()
                    end
                end
            end,
            {}
        )
        local v13 = {navigation, u5}
        v1 = React.useCallback(
            function(a1, a2)
                -- Line: 734
                -- upvalues: FFlagBuildPublishNavigationSheet (upval), FFlagBuildPublishSheetReturnOnBack (upval)
                -- upvalues: u82 (val), u36 (val), BuildOverflowMenuScreens (upval), navigation (val), u5 (val)
                -- types: a2: function?
                if FFlagBuildPublishNavigationSheet and a1 == "publish" then
                    if FFlagBuildPublishSheetReturnOnBack then
                        u82.current = a2
                    end

                    u36(true)

                    return
                end

                local v1 = BuildOverflowMenuScreens.SCREEN_BY_PAGE[a1]

                if v1 == nil then
                    return
                end

                navigation.navigate(
                    v1,
                    {target = u5}
                )
            end,
            v13
        )
        v2 = React.useCallback(
            function() -- Line: 753; upvalues: u31 (val)
                u31(true)
            end,
            {}
        )
        v13 = React.useCallback(
            function() -- Line: 756; upvalues: u31 (val)
                u31(false)
            end,
            {}
        )
        local v14 = {navigation, u5}
        local u120 = React.useCallback(
            function() -- Line: 761; upvalues: navigation (val), BuildOverflowMenuScreens (upval), u5 (val)
                navigation.navigate(
                    BuildOverflowMenuScreens.Screens.BuildPlaytestInviteManagement,
                    {target = u5}
                )
            end,
            v14
        )
        local v15 = nil

        if FFlagBuildExperienceLibrary then
            v3 = {u5}
            v15 = React.useCallback(
                function(a1) -- Line: 768; upvalues: u5 (val), openLibrary (upval); types: a1: string?
                    local placeId = if u5 == nil then nil else u5.placeId

                    if placeId ~= nil then
                        openLibrary(placeId, a1)
                    end
                end,
                v3
            )
        end

        v3 = {u120}
        v14 = React.useCallback(
            function() -- Line: 778; upvalues: u31 (val), FFlagBuildExperiencePrivateInvites (upval), u120 (val)
                u31(false)

                if FFlagBuildExperiencePrivateInvites then
                    u120()
                end
            end,
            v3
        )
        local v16 = {navigation, u5}
        local v17 = React.useCallback(
            function() -- Line: 784; upvalues: navigation (val), u602 (upval), u5 (val)
                navigation.navigate(
                    u602.BuildAgents,
                    {target = u5}
                )
            end,
            v16
        )
        local v18 = {navigation, u5}
        v3 = React.useCallback(
            function(a1)
                -- Line: 789
                -- upvalues: navigation (val), u602 (upval), u5 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval)
                navigation.navigate(
                    u602.BuildCreatorCredit,
                    {
                        target = u5,
                        entryContext = if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else a1 or "overflow_menu",
                    }
                )
            end,
            v18
        )
        local v19 = {navigation}
        v16 = React.useCallback(
            function(a1, a2) -- Line: 798; upvalues: navigation (val); types: a1: string
                navigation.navigate(
                    a1,
                    {target = a2}
                )
            end,
            v19
        )
        v18 = nil

        if FFlagEnableBuildAdPromotion then
            v4 = {navigation, u5}
            v18 = React.useCallback(
                function() -- Line: 806; upvalues: navigation (val), u602 (upval), u5 (val)
                    navigation.navigate(
                        u602.BuildGetUsers,
                        {target = u5}
                    )
                end,
                v4
            )
        end

        v4 = {navigation, u13}
        v19 = React.useCallback(
            function(a1) -- Line: 812; upvalues: navigation (val), u13 (val)
                navigation.setParams({target = a1})
                u13.bumpRefreshTick()
            end,
            v4
        )
        local universeId = if u5 == nil then nil else u5.universeId
        local createElement_2 = React.createElement
        local Fragment = React.Fragment
        local v20 = {}
        local createElement_3 = React.createElement
        local v21 = {
            includeStatusBar = true,
            BackgroundColor3 = v6.tokens.Color.Surface.Surface_0.Color3,
            BackgroundTransparency = v6.tokens.Color.Surface.Surface_0.Transparency,
        }
        local shouldIncludeBottomBar = v6.shouldIncludeBottomBar and not v8
        v21.includeBottomBar = shouldIncludeBottomBar
        v20.Page = createElement_3(
            FullscreenPageWithSafeArea,
            v21,
            {
                Page = if u5 == nil then
                    nil
                else
                    React.createElement(
                        BuildChatPage,
                        {
                            target = u5,
                            onOpenLibrary = v15,
                            initialPrompt = v5,
                            onClose = v12,
                            onOpenAgentsPage = v17,
                            onOpenCreatorCreditPage = v3,
                            onOpenGetUsersPage = v18,
                            onOpenConfigurationPage = v1,
                            onOpenInvitePicker = v2,
                            onOpenInviteManagement = u120,
                            onNavigateToResolvedTarget = v19,
                            isFocused = if not u524 then nil else v7,
                            isFocusedForCardTelemetry = if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else v7,
                            isDictationSurfaceVisible = if not FFlagBuildExperienceComposerDictation then nil else v7,
                            isFocusedForRatingDots = if not FFlagBuildExperienceSuggestedContentRating then nil else v7,
                            isFocusedForCarousel = if not FFlagBuildChatCardCarousel then nil else v7,
                        }
                    ),
            }
        )
        v20.Picker = if not v9 or universeId == nil then
            nil
        else
            React.createElement(
                PrivateInvitesPickerHost,
                {universeId = universeId, onClose = v13, onInvitesSent = v14}
            )
        v20.PublishSheet = if not FFlagBuildPublishNavigationSheet
            or u5 == nil or u5.universeId == nil then
            nil
        else
            React.createElement(
                PublishSheetController,
                {
                    isOpen = v10,
                    target = u5,
                    onClose = v11,
                    navigateToSubPage = v16,
                    isCovered = if not FFlagBuildPublishSheetReturnOnBack then nil else not v7,
                }
            )

        return createElement_2(Fragment, nil, v20)
    end,
}
local v4 = {}
v4[BuildOverflowMenuScreens.Screens.BuildPublish] = {screen = BuildOverflowMenuScreens.BuildPublishScreen}
local v5 = {}
v5[BuildOverflowMenuScreens.Screens.BuildSettings] = {screen = BuildOverflowMenuScreens.BuildSettingsScreen}
local v6 = {}
v6[BuildOverflowMenuScreens.Screens.BuildAudience] = {screen = BuildOverflowMenuScreens.BuildAudienceScreen}
local v7 = {}
v7[BuildOverflowMenuScreens.Screens.BuildPlaytestInviteManagement] = {screen = BuildOverflowMenuScreens.BuildPlaytestInviteManagementScreen}
local v8 = {}
v8[BuildOverflowMenuScreens.Screens.BuildTitleDescription] = {screen = BuildOverflowMenuScreens.BuildTitleDescriptionScreen}
local v9 = {}
v9[BuildOverflowMenuScreens.Screens.BuildVersionTitleDescription] = {screen = BuildOverflowMenuScreens.BuildVersionTitleDescriptionScreen}
local v10 = {}
v10[BuildOverflowMenuScreens.Screens.BuildMediaSelection] = {screen = BuildOverflowMenuScreens.BuildMediaSelectionScreen}
local v11 = {}
v11[u602.BuildAgents] = {
    screen = function(a1)
        -- Line: 896
        -- upvalues: useBuildPageLayout (val), useLiveSubagentTaskState (val), useLocalization (val)
        -- upvalues: LocalizationStrings (val), React (val), u602 (val), BuildNavigationParams (val)
        -- upvalues: SubagentStatus (val), FullscreenPageWithSafeArea (val), OverflowMenuPageShell (val)
        -- types: a1: table
        local navigation = a1.navigation
        local v1 = useBuildPageLayout()
        local v2 = useLiveSubagentTaskState(navigation)

        return React.createElement(
            FullscreenPageWithSafeArea,
            {
                includeStatusBar = true,
                BackgroundColor3 = v1.tokens.Color.Surface.Surface_0.Color3,
                BackgroundTransparency = v1.tokens.Color.Surface.Surface_0.Transparency,
                includeBottomBar = v1.shouldIncludeBottomBar,
            },
            {
                Page = React.createElement(
                    OverflowMenuPageShell,
                    {
                        scrollPerformanceIntervalName = "LuaApp_Build_Agents_Scroll",
                        testId = "BuildPage.AgentsPage",
                        title = useLocalization({agents = LocalizationStrings.SUBAGENT_STATUS_AGENTS}).agents,
                        onClose = React.useCallback(
                            function() -- Line: 905; upvalues: navigation (val)
                                navigation.goBack()
                            end,
                            {navigation}
                        ),
                        content = React.createElement(
                            SubagentStatus.AgentsList,
                            {
                                testId = "BuildPage.AgentsList",
                                groups = if v2 == nil then {} else v2.groups,
                                onAgentActivated = React.useCallback(
                                    function(a1)
                                        -- Line: 908
                                        -- upvalues: navigation (val), u602 (upval), BuildNavigationParams (upval)
                                        navigation.navigate(
                                            u602.BuildAgentDetails,
                                            {
                                                target = BuildNavigationParams.getTarget(navigation),
                                                subagentTaskGroupName = a1.name,
                                            }
                                        )
                                    end,
                                    {navigation}
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end,
}
local v12 = {}
v12[u602.BuildAgentDetails] = {
    screen = function(a1)
        -- Line: 937
        -- upvalues: useBuildPageLayout (val), useLiveSubagentTaskState (val), BuildNavigationParams (val)
        -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), SubagentStatus (val), View (val)
        -- upvalues: FullscreenPageWithSafeArea (val), OverflowMenuPageShell (val)
        -- types: a1: table
        local v1
        local navigation = a1.navigation
        local v2 = useBuildPageLayout()
        local v3 = useLiveSubagentTaskState(navigation)
        local v4 = BuildNavigationParams.getSubagentTaskGroupName(navigation)

        if v3 ~= nil then
            if v4 ~= nil then
                for i, j in v3.groups do
                    if j.name == v4 then
                        v1 = j
                        return React.createElement(
                            FullscreenPageWithSafeArea,
                            {
                                includeStatusBar = true,
                                BackgroundColor3 = v2.tokens.Color.Surface.Surface_0.Color3,
                                BackgroundTransparency = v2.tokens.Color.Surface.Surface_0.Transparency,
                                includeBottomBar = v2.shouldIncludeBottomBar,
                            },
                            {
                                Page = React.createElement(
                                    OverflowMenuPageShell,
                                    {
                                        scrollPerformanceIntervalName = "LuaApp_Build_AgentDetails_Scroll",
                                        testId = "BuildPage.AgentDetailsPage",
                                        title = v4
                                            or useLocalization({agents = LocalizationStrings.SUBAGENT_STATUS_AGENTS}).agents,
                                        onClose = React.useCallback(
                                            function() -- Line: 948; upvalues: navigation (val)
                                                navigation.goBack()
                                            end,
                                            {navigation}
                                        ),
                                        content = if v1 == nil then
                                            React.createElement(
                                                View,
                                                {tag = "size-full"}
                                            )
                                        else
                                            React.createElement(
                                                SubagentStatus.AgentDetailsList,
                                                {testId = "BuildPage.AgentDetailsList", group = v1}
                                            ),
                                    }
                                ),
                            }
                        )
                    end
                end
            end
        end

        v1 = nil

        return React.createElement(
            FullscreenPageWithSafeArea,
            {
                includeStatusBar = true,
                BackgroundColor3 = v2.tokens.Color.Surface.Surface_0.Color3,
                BackgroundTransparency = v2.tokens.Color.Surface.Surface_0.Transparency,
                includeBottomBar = v2.shouldIncludeBottomBar,
            },
            {
                Page = React.createElement(
                    OverflowMenuPageShell,
                    {
                        scrollPerformanceIntervalName = "LuaApp_Build_AgentDetails_Scroll",
                        testId = "BuildPage.AgentDetailsPage",
                        title = v4
                            or useLocalization({agents = LocalizationStrings.SUBAGENT_STATUS_AGENTS}).agents,
                        onClose = React.useCallback(
                            function() -- Line: 948; upvalues: navigation (val)
                                navigation.goBack()
                            end,
                            {navigation}
                        ),
                        content = if v1 == nil then
                            React.createElement(
                                View,
                                {tag = "size-full"}
                            )
                        else
                            React.createElement(
                                SubagentStatus.AgentDetailsList,
                                {testId = "BuildPage.AgentDetailsList", group = v1}
                            ),
                    }
                ),
            }
        )
    end,
}
local v13 = {}
v13[u602.BuildCreatorCredit] = {
    screen = function(a1)
        -- Line: 977
        -- upvalues: FFlagBuildExperiencePageImpressions (val), useBuildPageImpression (val)
        -- upvalues: BuildNavigationParams (val), FFlagBuildExperienceAdsAndRobuxTelemetry (val)
        -- upvalues: getCreatorCreditUsageImpressionParameters (val), useBuildPageLayout (val), useLocalization (val)
        -- upvalues: LocalizationStrings (val), React (val), CreatorCreditPageContainer (val)
        -- upvalues: FullscreenPageWithSafeArea (val), OverflowMenuPageShell (val)
        -- upvalues: CreatorCreditBalanceChipContainer (val)
        -- types: a1: table
        local navigation = a1.navigation

        if FFlagBuildExperiencePageImpressions then
            useBuildPageImpression("creator-credit-ai-usage", BuildNavigationParams.getTarget(navigation), nil, if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else getCreatorCreditUsageImpressionParameters(BuildNavigationParams.getUsageEntryContext(navigation)))
        end

        local v1 = useBuildPageLayout()

        return React.createElement(
            FullscreenPageWithSafeArea,
            {
                includeStatusBar = true,
                BackgroundColor3 = v1.tokens.Color.Surface.Surface_0.Color3,
                BackgroundTransparency = v1.tokens.Color.Surface.Surface_0.Transparency,
                includeBottomBar = v1.shouldIncludeBottomBar,
            },
            {
                Page = React.createElement(
                    OverflowMenuPageShell,
                    {
                        scrollPerformanceIntervalName = "LuaApp_Build_CreatorCredit_Scroll",
                        testId = "BuildPage.CreatorCreditPage",
                        title = (useLocalization({pageTitle = LocalizationStrings.CREATOR_CREDIT_PAGE_TITLE})).pageTitle,
                        onClose = React.useCallback(
                            function() -- Line: 995; upvalues: navigation (val)
                                navigation.goBack()
                            end,
                            {navigation}
                        ),
                        content = React.createElement(CreatorCreditPageContainer, nil),
                        headerTrailing = React.createElement(CreatorCreditBalanceChipContainer),
                    }
                ),
            }
        )
    end,
}
v1[1] = v2
v1[2] = v3
v1[3] = v4
v1[4] = v5
v1[5] = v6
v1[6] = v7
v1[7] = v8
v1[8] = v9
v1[9] = v10
v1[10] = v11
v1[11] = v12
v1[12] = v13

if FFlagBuildExperienceMonetizationNativeUI then
    v4 = {}
    v4[BuildOverflowMenuScreens.Screens.BuildMonetization] = {
        screen = function(a1)
            -- Line: 308
            -- upvalues: BuildNavigationParams (val), React (val), RoactNavigation (val), BuildOverflowMenuScreens (val)
            -- upvalues: ChatSheet (val), u235 (val)
            -- types: a1: table
            local navigation = a1.navigation
            local v1 = BuildNavigationParams.getTarget(navigation)
            local u9, u10 = React.useState(false)
            local u12 = v1 ~= nil
            local v2 = {u12}
            local v3 = React.useCallback(
                function() -- Line: 313; upvalues: u12 (val), u10 (val)
                    if u12 then
                        u10(true)
                    end
                end,
                v2
            )
            local u25 = React.useCallback(
                function() -- Line: 318; upvalues: u10 (val)
                    u10(false)
                end,
                {}
            )
            local v4 = {u9, navigation, u25}

            React.useEffect(
                function() -- Line: 322; upvalues: u9 (val), navigation (val), RoactNavigation (upval), u25 (val)
                    if not u9 then
                        return
                    end

                    local u7 = navigation.addListener(RoactNavigation.Events.WillBlur, u25)

                    return function() -- Line: 327; upvalues: u7 (val)
                        u7.remove()
                    end
                end,
                v4
            )

            local createElement = React.createElement
            local Fragment = React.Fragment
            local v5 = {
                Page = React.createElement(
                    BuildOverflowMenuScreens.BuildMonetizationScreen,
                    {navigation = navigation, onComposerActivated = v3}
                ),
            }
            v5.Chat = if not u9 or v1 == nil then
                nil
            else
                React.createElement(
                    ChatSheet,
                    {
                        autoFocusComposer = true,
                        defaultSnapPointIndex = 1,
                        isOpen = true,
                        onClose = u25,
                        placeId = v1.placeId,
                        sessionId = v1.sessionId,
                        snapPoints = u235,
                        universeId = v1.universeId,
                    }
                )

            return createElement(Fragment, nil, v5)
        end,
    }

    table.insert(v1, v4)
end

if FFlagBuildExperienceAnalytics then
    v4 = {}
    v4[BuildOverflowMenuScreens.Screens.BuildStats] = {screen = BuildOverflowMenuScreens.BuildStatsScreen}

    table.insert(v1, v4)
end

if FFlagEnableBuildAdPromotion then
    v4 = {}
    v4[u602.BuildGetUsers] = {
        screen = function(a1)
            -- Line: 1018
            -- upvalues: useBuildPageLayout (val), BuildNavigationParams (val)
            -- upvalues: FFlagBuildExperiencePageImpressions (val), useBuildPageImpression (val), useLocalization (val)
            -- upvalues: LocalizationStrings (val), React (val), useAdsStatsPageViewModel (val), AdsStatsView (val)
            -- upvalues: View (val), Button (val), IconName (val), InputSize (val), ButtonVariant (val)
            -- upvalues: FillBehavior (val), FullscreenPageWithSafeArea (val), OverflowMenuPageShell (val)
            -- upvalues: AdsManagerMenuButton (val), OverlayProvider (val), AdCampaignCreatedToast (val)
            local navigation = a1.navigation
            local v1 = useBuildPageLayout()
            local v2 = BuildNavigationParams.getTarget(navigation)
            local universeId = if v2 == nil then nil else v2.universeId

            if FFlagBuildExperiencePageImpressions then
                useBuildPageImpression("get-users", v2)
            end

            local pageTitle = useLocalization({pageTitle = LocalizationStrings.ADS_STATS_PAGE_TITLE}).pageTitle
            local v3 = {navigation}
            local v4 = React.useCallback(
                function() -- Line: 1032; upvalues: navigation (val)
                    navigation.goBack()
                end,
                v3
            )
            local v5 = useAdsStatsPageViewModel(universeId)
            v3 = React.createElement(AdsStatsView, v5)
            local v6, v7 = React.useState(nil)
            local v8 = not v5.isLoading and not v5.isFailed and not v5.hasCampaigns
            local v9 = if v5.isLoading or v5.isFailed then
                nil
            else
                React.createElement(
                    View,
                    {tag = "col size-full-0 auto-y", testId = "BuildPage.GetUsers.Footer"},
                    {
                        ToastAnchor = React.createElement(
                            View,
                            {
                                LayoutOrder = 1,
                                tag = "size-full-0",
                                testId = "BuildPage.GetUsers.ToastAnchor",
                                ref = v7,
                            }
                        ),
                        Actions = React.createElement(
                            View,
                            {
                                LayoutOrder = 2,
                                tag = "row size-full-0 auto-y padding-y-medium",
                                testId = "BuildPage.GetUsers.Actions",
                            },
                            {
                                Create = React.createElement(
                                    Button,
                                    {
                                        testId = "BuildPage.GetUsers.Create",
                                        text = v5.createButtonText,
                                        icon = if not v5.createButtonIsExternal then
                                            nil
                                        else
                                            IconName.ArrowUpRightFromSquare,
                                        size = InputSize.Large,
                                        variant = ButtonVariant.Emphasis,
                                        fillBehavior = FillBehavior.Fill,
                                        width = UDim.new(1, 0),
                                        isLoading = v5.isPromotionCreatePending,
                                        onActivated = v5.onCreatePrimary,
                                    }
                                ),
                            }
                        ),
                    }
                )
            local createElement_5 = React.createElement
            local v10 = {
                includeStatusBar = true,
                BackgroundColor3 = v1.tokens.Color.Surface.Surface_0.Color3,
                BackgroundTransparency = v1.tokens.Color.Surface.Surface_0.Transparency,
                includeBottomBar = v1.shouldIncludeBottomBar,
            }
            local v11 = {
                Page = React.createElement(
                    OverflowMenuPageShell,
                    {
                        scrollPerformanceIntervalName = "LuaApp_Build_GetUsers_Scroll",
                        testId = "BuildPage.GetUsersPage",
                        title = pageTitle,
                        onClose = v4,
                        content = v3,
                        footer = v9,
                        disableScrolling = v8,
                        headerTrailing = React.createElement(
                            AdsManagerMenuButton,
                            {
                                testId = "BuildPage.GetUsersPage.AdsManagerMenu",
                                universeId = universeId,
                            }
                        ),
                    }
                ),
            }
            v11.SuccessToast = if not v5.showCreateSuccessToast or v6 == nil then
                nil
            else
                React.createElement(
                    OverlayProvider,
                    {gui = v6},
                    {
                        Toast = React.createElement(
                            AdCampaignCreatedToast,
                            {
                                testId = "BuildPage.GetUsers.SuccessToast",
                                onClose = v5.onDismissCreateSuccessToast,
                                title = v5.createSuccessToastText,
                            }
                        ),
                    }
                )

            return createElement_5(FullscreenPageWithSafeArea, v10, v11)
        end,
    }

    table.insert(v1, v4)
end

if FFlagBuildInspirationTab then
    v4 = {}
    v4[u602.BuildInspirationSeeMore] = {
        screen = function(a1)
            -- Line: 874
            -- upvalues: useBuildPageLayout (val), useOpenBuildChat (val), React (val), FullscreenPageWithSafeArea (val)
            -- upvalues: BuildInspirationSeeMorePage (val)
            -- types: a1: table
            local navigation = a1.navigation
            local v1 = useBuildPageLayout()

            return React.createElement(
                FullscreenPageWithSafeArea,
                {
                    includeStatusBar = true,
                    BackgroundColor3 = v1.tokens.Color.Surface.Surface_0.Color3,
                    BackgroundTransparency = v1.tokens.Color.Surface.Surface_0.Transparency,
                    includeBottomBar = v1.shouldIncludeBottomBar,
                },
                {
                    Page = React.createElement(
                        BuildInspirationSeeMorePage,
                        {
                            sort = navigation.getParam("sort"),
                            onClose = React.useCallback(
                                function() -- Line: 878; upvalues: navigation (val)
                                    navigation.goBack()
                                end,
                                {navigation}
                            ),
                            onOpenChat = useOpenBuildChat(navigation),
                        }
                    ),
                }
            )
        end,
    }

    table.insert(v1, v4)
end

v4 = {}
v4[u602.BuildSearch] = {
    screen = function(a1)
        -- Line: 573
        -- upvalues: useBuildPageLayout (val), useNavigationFocus (val), useOnScreenKeyboardVisible (val)
        -- upvalues: GetSearchQueryStore (val), SignalsReact (val), useLocalization (val), useOpenBuildChat (val)
        -- upvalues: FFlagBuildExperienceEventContextTelemetry (val), useMyCreationsResults (val), React (val)
        -- upvalues: useScrollPerformanceTracker (val), ExperienceResultsLoadingSkeleton (val)
        -- upvalues: FullscreenPageWithSafeArea (val), SearchPageContainer (val), BuildSearchResults (val)
        -- types: a1: table
        local screenProps = a1.screenProps or {}
        local navigation = a1.navigation
        local v1 = useBuildPageLayout()
        local v2 = useNavigationFocus()
        local v3 = useOnScreenKeyboardVisible()
        local searchQueryStore = navigation.getParam("searchQueryStore")

        if not searchQueryStore then
            searchQueryStore = screenProps.searchQueryStore

            if not searchQueryStore then
                searchQueryStore = GetSearchQueryStore()
            end
        end

        local v4 = SignalsReact.useSignalBinding(searchQueryStore.getDraftQuery)
        local v5 = useLocalization({searchbarPlaceholder = "Feature.Build.Label.SearchGames"})
        local v6 = useOpenBuildChat(navigation, if not FFlagBuildExperienceEventContextTelemetry then nil else "search_results")
        local u46 = useMyCreationsResults({
            creatorAgentChatStore = screenProps.creatorAgentChatStore,
            configurationStore = screenProps.configurationStore,
            searchStore = screenProps.searchStore,
            searchQueryStore = searchQueryStore,
            isFocused = v2,
        })
        local u50 = React.useRef(nil)
        local current = u50.current
        local v7 = v4:map(function(a1) -- Line: 597; upvalues: u50 (val); types: a1: string
            local current = u50.current

            if current ~= nil then
                return current.query
            end

            return a1
        end)
        local results = if current == nil then u46 else current.results
        local v8 = React.useRef(nil)

        useScrollPerformanceTracker("LuaApp_Build_Search_Scroll", v8)

        local useCallback = React.useCallback
        local v9 = {results.isLoadingMore}
        local v10 = useCallback(
            function() -- Line: 604; upvalues: results (val), React (upval), ExperienceResultsLoadingSkeleton (upval)
                if not results.isLoadingMore then
                    return nil
                end

                return React.createElement(
                    ExperienceResultsLoadingSkeleton,
                    {LayoutOrder = 1, index = 1, testIdPrefix = "SearchPage"}
                )
            end,
            v9
        )
        local v11 = {u50, navigation, u46, searchQueryStore}
        local v12 = React.useCallback(
            function() -- Line: 615; upvalues: searchQueryStore (val), u50 (val), u46 (val), navigation (val)
                local v1 = searchQueryStore.getDraftQuery()
                local v2 = {query = v1, results = u46}
                local isSettledNoResults = true

                if v1 ~= "" then
                    isSettledNoResults = true

                    if v1 == u46.query then
                        isSettledNoResults = u46.isSettledNoResults
                    end
                end

                v2.showEmptyState = isSettledNoResults
                u50.current = v2

                searchQueryStore.endSearch()
                navigation.goBack()
            end,
            v11
        )
        local v13 = {searchQueryStore}

        React.useEffect(
            function() -- Line: 626; upvalues: searchQueryStore (val)
                searchQueryStore.beginSearch()
                return searchQueryStore.endSearch
            end,
            v13
        )

        local createElement = React.createElement
        v13 = {
            includeStatusBar = true,
            BackgroundColor3 = v1.tokens.Color.Surface.Surface_0.Color3,
            BackgroundTransparency = v1.tokens.Color.Surface.Surface_0.Transparency,
        }
        local shouldIncludeBottomBar = v1.shouldIncludeBottomBar and not v3
        v13.includeBottomBar = shouldIncludeBottomBar

        return createElement(
            FullscreenPageWithSafeArea,
            v13,
            {
                Page = React.createElement(
                    SearchPageContainer,
                    {
                        showEmptyState = false,
                        ref = v8,
                        createFooter = v10,
                        onBack = v12,
                        onCanvasPositionChangedCallback = results.loadMoreIfNeeded,
                        onCanvasSizeChangedCallback = results.loadMoreIfNeeded,
                        refresh = results.refresh,
                        searchBarProps = {
                            clear = searchQueryStore.clear,
                            onFocusGained = searchQueryStore.beginSearch,
                            placeholder = v5.searchbarPlaceholder,
                            query = v7,
                            setQuery = searchQueryStore.setQuery,
                            shouldFocus = v2,
                        },
                    },
                    {
                        ExperienceResults = React.createElement(
                            BuildSearchResults,
                            {
                                closingSnapshot = u50,
                                onOpenChat = v6,
                                results = u46,
                                searchQueryStore = searchQueryStore,
                            }
                        ),
                    }
                ),
            }
        )
    end,
}

table.insert(v1, v4)

local u1406 = RoactNavigation.createRobloxStackNavigator(
    v1,
    {initialRouteName = u602.BuildHome}
)

local function BuildPage(a1)
    -- Line: 1211
    -- upvalues: useTTINavigationTracking (val), FFlagBuildInspirationTab (val), React (val)
    -- upvalues: registerBuildSduiActions (val), useBuildPageEligibility (val), u525 (val)
    -- upvalues: FFlagBuildExperienceHideNavBarOnSubPages (val), useManageBuildNavBarVisibility (val), u602 (val)
    -- upvalues: u1406 (val), BuildEligibilityDialog (val), View (val), Loading (val), IconSize (val)
    -- types: a1: table
    useTTINavigationTracking("NavigateTo_" .. a1.navigation.state.routeName)

    if FFlagBuildInspirationTab then
        React.useEffect(
            function() -- Line: 1214; upvalues: registerBuildSduiActions (upval)
                registerBuildSduiActions()
            end,
            {}
        )
    end

    local v1 = a1.navigation.getParam(
        "extraProps",
        {}
    )
    local v2 = useBuildPageEligibility.useBuildPageEligibility(u525)

    if FFlagBuildExperienceHideNavBarOnSubPages then
        useManageBuildNavBarVisibility(a1.navigation, u602.BuildHome)
    end

    if v2.canEnterBuild then
        return React.createElement(
            u1406,
            {navigation = a1.navigation, screenProps = v1}
        )
    end

    if v2.status == useBuildPageEligibility.Status.Ineligible then
        return React.createElement(
            BuildEligibilityDialog,
            {
                variant = useBuildPageEligibility.Status.Ineligible,
                onDismiss = v2.onDialogDismiss,
            }
        )
    end

    if v2.status == useBuildPageEligibility.Status.Error then
        return React.createElement(
            BuildEligibilityDialog,
            {
                variant = useBuildPageEligibility.Status.Error,
                onDismiss = v2.onDialogDismiss,
            }
        )
    end

    if v2.status == useBuildPageEligibility.Status.Refreshing then
        return React.createElement(
            View,
            {
                tag = "col align-x-center align-y-center size-full",
                testId = "BuildPage.EligibilityLoading",
            },
            {
                Spinner = React.createElement(
                    Loading,
                    {size = IconSize.Large}
                ),
            }
        )
    end

    return React.createElement(
        View,
        {tag = "size-full", testId = "BuildPage.EligibilityPrompting"}
    )
end

v4 = React.Component:extend("BuildPageScreen")

function v4.render(a1) -- Line: 1258; upvalues: React (val), BuildPage (val)
    return React.createElement(BuildPage, a1.props)
end

v4.router = u1406.router

return v4