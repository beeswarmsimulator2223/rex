-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.BuildPillMenuPageHost
-- Decompile time: 29.61 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local SignalsReact = require(Parent.SignalsReact)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local RoactNavigation = require(Parent.RoactNavigation)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceAnalytics = SharedFlags.FFlagBuildExperienceAnalytics
local FFlagMyStatsMediaSelector = SharedFlags.FFlagMyStatsMediaSelector
local View = Foundation.View
local OverlayProvider = Foundation.OverlayProvider
local useOverlay = Foundation.Hooks.useOverlay
local BuildOverflowMenuScreens = require(script.Parent.BuildOverflowMenuScreens)
local FFlagBuildExperiencePageImpressions = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)
local useBuildPageImpression = require(BuildExperience.Telemetry.useBuildPageImpression)
local getCreatorCreditUsageImpressionParameters = require(BuildExperience.Telemetry.getCreatorCreditUsageImpressionParameters)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceModelPicker = require(BuildExperience.Flags.FFlagBuildExperienceModelPicker)
local PrivateInvitesPickerContainer = require(BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerContainer)
local PrivateInvitesManagementContainer = require(BuildExperience.Components.GameConfigurations.PrivateInvitesManagement.PrivateInvitesManagementContainer)
local OverflowMenuPageShell = require(script.Parent.OverflowMenuPageShell)
local BuildExperienceCompositionStyleSheet = require(BuildExperience.Components.BuildExperienceCompositionStyleSheet)
local CreatorCreditPageContainer = require(BuildExperience.Components.CreatorCreditSheet.CreatorCreditPageContainer)
local SubagentStatus = require(BuildExperience.Components.SubagentStatus)

require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)

local BuildNavigationParams = require(BuildExperience.utils.BuildNavigationParams)
local useSessionSummary = require(BuildExperience.Chat.useSessionSummary)
local CreatorCreditBalanceChipContainer = require(BuildExperience.Components.CreatorCreditSheet.CreatorCreditBalanceChip.CreatorCreditBalanceChipContainer)
local u123 = {
    Launcher = "BuildPillMenuLauncher",
    BuildAgents = "BuildPillMenuAgents",
    BuildAgentDetails = "BuildPillMenuAgentDetails",
    BuildCreatorCredit = "BuildPillMenuCreatorCredit",
}

local function findGroup(a1, a2) -- Line: 102; types: a2: string?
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

local v1 = {}
local v2 = {
    BuildPillMenuLauncher = {
        screen = function(a1) -- Line: 116; upvalues: React (val), BuildOverflowMenuScreens (val); types: a1: table
            local navigation = a1.navigation
            local screenProps = a1.screenProps
            local useEffect = React.useEffect
            local v1 = {
                navigation,
                screenProps.initialPage,
                screenProps.initialScreen,
                screenProps.target,
            }

            useEffect(
                function()
                    -- Line: 120
                    -- upvalues: screenProps (val), BuildOverflowMenuScreens (upval), navigation (val)
                    if screenProps.initialPage == nil then
                        if screenProps.initialScreen ~= nil then
                            navigation.navigate(
                                screenProps.initialScreen,
                                {dismissOnBack = true, target = screenProps.target}
                            )
                        end

                        return
                    end

                    local v1 = BuildOverflowMenuScreens.SCREEN_BY_PAGE[screenProps.initialPage]

                    if v1 == nil then
                        return
                    end

                    navigation.navigate(
                        v1,
                        {target = screenProps.target}
                    )
                end,
                v1
            )

            return nil
        end,
    },
}
local v3 = {}
v3[BuildOverflowMenuScreens.Screens.BuildPublish] = {screen = BuildOverflowMenuScreens.BuildPublishScreen}
local v4 = {}
v4[BuildOverflowMenuScreens.Screens.BuildSettings] = {screen = BuildOverflowMenuScreens.BuildSettingsScreen}
local v5 = {}
v5[BuildOverflowMenuScreens.Screens.BuildAudience] = {screen = BuildOverflowMenuScreens.BuildAudienceScreen}
local v6 = {}
v6[BuildOverflowMenuScreens.Screens.BuildPrivateInvitesPicker] = {screen = BuildOverflowMenuScreens.BuildPrivateInvitesPickerScreen}
local v7 = {}
v7[BuildOverflowMenuScreens.Screens.BuildPlaytestInviteManagement] = {screen = BuildOverflowMenuScreens.BuildPlaytestInviteManagementScreen}
local v8 = {}
v8[BuildOverflowMenuScreens.Screens.BuildTitleDescription] = {screen = BuildOverflowMenuScreens.BuildTitleDescriptionScreen}
local v9 = {}
v9[BuildOverflowMenuScreens.Screens.BuildVersionTitleDescription] = {screen = BuildOverflowMenuScreens.BuildVersionTitleDescriptionScreen}
local v10 = {
    BuildPillMenuAgents = {
        screen = function(a1)
            -- Line: 142
            -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), SubagentStatus (val)
            -- upvalues: OverflowMenuPageShell (val)
            -- types: a1: table
            local navigation = a1.navigation
            local screenProps = a1.screenProps
            local subagentTaskState = screenProps.subagentTaskState

            return React.createElement(
                OverflowMenuPageShell,
                {
                    scrollPerformanceIntervalName = "LuaApp_Build_Agents_Scroll",
                    testId = "BuildPillMenu.AgentsPage",
                    title = useLocalization({agents = LocalizationStrings.SUBAGENT_STATUS_AGENTS}).agents,
                    onClose = screenProps.onClose,
                    content = React.createElement(
                        SubagentStatus.AgentsList,
                        {
                            testId = "BuildPillMenu.AgentsList",
                            groups = if subagentTaskState == nil then {} else subagentTaskState.groups,
                            onAgentActivated = React.useCallback(
                                function(a1) -- Line: 151; upvalues: navigation (val), screenProps (val)
                                    navigation.navigate(
                                        "BuildPillMenuAgentDetails",
                                        {
                                            target = screenProps.target,
                                            subagentTaskGroupName = a1.name,
                                        }
                                    )
                                end,
                                {navigation, screenProps.target}
                            ),
                        }
                    ),
                }
            )
        end,
    },
}
local v11 = {
    BuildPillMenuAgentDetails = {
        screen = function(a1)
            -- Line: 173
            -- upvalues: BuildNavigationParams (val), useLocalization (val), LocalizationStrings (val), React (val)
            -- upvalues: SubagentStatus (val), View (val), OverflowMenuPageShell (val)
            -- types: a1: table
            local v1
            local navigation = a1.navigation
            local screenProps = a1.screenProps
            local subagentTaskState = BuildNavigationParams.getSubagentTaskState(navigation)
                or screenProps.subagentTaskState
            local v2 = BuildNavigationParams.getSubagentTaskGroupName(navigation)

            if subagentTaskState ~= nil then
                if v2 ~= nil then
                    for i, j in subagentTaskState.groups do
                        if j.name == v2 then
                            v1 = j
                            return React.createElement(
                                OverflowMenuPageShell,
                                {
                                    scrollPerformanceIntervalName = "LuaApp_Build_AgentDetails_Scroll",
                                    testId = "BuildPillMenu.AgentDetailsPage",
                                    title = v2
                                        or useLocalization({agents = LocalizationStrings.SUBAGENT_STATUS_AGENTS}).agents,
                                    onClose = React.useCallback(
                                        function() -- Line: 184; upvalues: navigation (val)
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
                                            {testId = "BuildPillMenu.AgentDetailsList", group = v1}
                                        ),
                                }
                            )
                        end
                    end
                end
            end

            v1 = nil

            return React.createElement(
                OverflowMenuPageShell,
                {
                    scrollPerformanceIntervalName = "LuaApp_Build_AgentDetails_Scroll",
                    testId = "BuildPillMenu.AgentDetailsPage",
                    title = v2
                        or useLocalization({agents = LocalizationStrings.SUBAGENT_STATUS_AGENTS}).agents,
                    onClose = React.useCallback(
                        function() -- Line: 184; upvalues: navigation (val)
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
                            {testId = "BuildPillMenu.AgentDetailsList", group = v1}
                        ),
                }
            )
        end,
    },
}
local v12 = {
    BuildPillMenuCreatorCredit = {
        screen = function(a1)
            -- Line: 206
            -- upvalues: FFlagBuildExperiencePageImpressions (val), useBuildPageImpression (val)
            -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), getCreatorCreditUsageImpressionParameters (val)
            -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), CreatorCreditPageContainer (val)
            -- upvalues: OverflowMenuPageShell (val), CreatorCreditBalanceChipContainer (val)
            -- types: a1: table
            local screenProps = a1.screenProps

            if FFlagBuildExperiencePageImpressions then
                useBuildPageImpression("creator-credit-ai-usage", screenProps.target, nil, if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else getCreatorCreditUsageImpressionParameters(screenProps.usageEntryContext))
            end

            return React.createElement(
                OverflowMenuPageShell,
                {
                    scrollPerformanceIntervalName = "LuaApp_Build_CreatorCredit_Scroll",
                    testId = "BuildPillMenu.CreatorCreditPage",
                    title = (useLocalization({pageTitle = LocalizationStrings.CREATOR_CREDIT_PAGE_TITLE})).pageTitle,
                    onClose = React.useCallback(
                        function() -- Line: 223; upvalues: screenProps (val)
                            screenProps.onClose()
                        end,
                        {screenProps.onClose}
                    ),
                    content = React.createElement(CreatorCreditPageContainer, nil),
                    headerTrailing = React.createElement(CreatorCreditBalanceChipContainer),
                }
            )
        end,
    },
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

if FFlagBuildExperienceMonetizationNativeUI then
    v4 = {}
    v4[BuildOverflowMenuScreens.Screens.BuildMonetization] = {screen = BuildOverflowMenuScreens.BuildMonetizationScreen}

    table.insert(v1, v4)
end

if FFlagBuildExperienceAnalytics then
    v4 = {}
    v4[BuildOverflowMenuScreens.Screens.BuildStats] = {screen = BuildOverflowMenuScreens.BuildStatsScreen}

    table.insert(v1, v4)
end

if FFlagMyStatsMediaSelector then
    v4 = {}
    v4[BuildOverflowMenuScreens.Screens.BuildMediaSelection] = {screen = BuildOverflowMenuScreens.BuildMediaSelectionScreen}

    table.insert(v1, v4)
end

local u213 = RoactNavigation.createAppContainer(
    RoactNavigation.createRobloxStackNavigator(
        v1,
        {initialRouteName = "BuildPillMenuLauncher"}
    )
)

local function getOverlayScreenGui(a1) -- Line: 323; types: a1: userdata
    if a1:IsA("ScreenGui") then
        return a1
    end

    return a1:FindFirstAncestorOfClass("ScreenGui")
end

local function getInitialPage(a1) -- Line: 331; types: a1: table?
    if a1 ~= nil and a1.type == "overflow" then
        return a1.page
    end

    return nil
end

local function getInitialScreen(a1) -- Line: 335; upvalues: BuildOverflowMenuScreens (val); types: a1: table?
    if a1 == nil then
        return nil
    end

    if a1.type == "agents" then
        return "BuildPillMenuAgents"
    end

    if a1.type == "invitePicker" then
        return BuildOverflowMenuScreens.Screens.BuildPrivateInvitesPicker
    end

    if a1.type == "creator-credit" then
        return "BuildPillMenuCreatorCredit"
    end

    if a1.type == "screen" then
        return a1.screen
    end

    return nil
end

local function getScreenTarget(a1) -- Line: 356; types: a1: table?
    if a1 ~= nil and a1.type == "screen" then
        return a1.target
    end

    return nil
end

local function getUsageEntryContext(a1) -- Line: 360; types: a1: table?
    if a1 ~= nil and a1.type == "creator-credit" then
        return a1.entryContext
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 364
    -- upvalues: useLocalization (val), LocalizationStrings (val), useOverlay (val), React (val), u123 (val)
    -- upvalues: BuildOverflowMenuScreens (val), FFlagBuildExperienceModelPicker (val), SignalsReact (val)
    -- upvalues: LocalUserIdStore (val), CreatorAgentChat (val), useSessionSummary (val)
    -- upvalues: PrivateInvitesPickerContainer (val), View (val), OverflowMenuPageShell (val)
    -- upvalues: PrivateInvitesManagementContainer (val), u213 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (val)
    -- upvalues: ReactRoblox (val), BuildExperienceCompositionStyleSheet (val), OverlayProvider (val)
    -- upvalues: FFlagBuildExperiencePageImpressions (val)
    -- types: a1: table
    local privateInvitesPageTitle = useLocalization({privateInvitesPageTitle = LocalizationStrings.PRIVATE_INVITES_PAGE_TITLE}).privateInvitesPageTitle
    local v1 = useOverlay()
    local v2, u13 = React.useState(nil)
    local activePage = a1.activePage
    local page = if activePage == nil then
        nil
    else
        if activePage.type ~= "overflow" then nil else activePage.page
    local activePage_2 = a1.activePage
    local BuildAgents = if activePage_2 ~= nil then
        if activePage_2.type ~= "agents" then
            if activePage_2.type ~= "invitePicker" then
                if activePage_2.type ~= "creator-credit" then
                    if activePage_2.type ~= "screen" then nil else activePage_2.screen
                else
                    u123.BuildCreatorCredit
            else
                BuildOverflowMenuScreens.Screens.BuildPrivateInvitesPicker
        else
            u123.BuildAgents
    else
        nil
    local activePage_3 = a1.activePage
    local target = if activePage_3 == nil then
        nil
    else
        if activePage_3.type ~= "screen" then nil else activePage_3.target
    local v3 = nil

    if FFlagBuildExperienceModelPicker then
        v3 = SignalsReact.useSignalState(LocalUserIdStore.getCurrentUserId)
    end

    local useMemo = React.useMemo
    local v4 = {
        a1.target.universeId,
        a1.target.placeId,
        a1.target.sessionId,
        v3,
    }
    local subagentTaskState = useSessionSummary(
        (useMemo(
            function() -- Line: 379; upvalues: CreatorAgentChat (upval), a1 (val)
                return CreatorAgentChat.getCreatorAgentChatStore().getSessionForProject(a1.target.universeId, a1.target.placeId, a1.target.sessionId)
            end,
            v4
        ))
    ).subagentTaskState
    v4 = if v1 == nil then
        nil
    else
        if not v1:IsA("ScreenGui") then v1:FindFirstAncestorOfClass("ScreenGui") else v1
    local Parent = if v4 == nil then v1 else if v4.Parent == nil then v1 else v4.Parent
    local DisplayOrder = if v4 == nil then 0 else v4.DisplayOrder
    local useEffect = React.useEffect
    local v5 = {a1.activePage}

    useEffect(
        function() -- Line: 390; upvalues: a1 (val), u13 (val)
            if a1.activePage == nil then
                u13(nil)
            end
        end,
        v5
    )

    if a1.activePage ~= nil and v1 ~= nil then
        local v6

        if a1.activePage.type == "invitePicker" then
            local createElement = React.createElement
            v5 = {universeId = a1.target.universeId, onClose = a1.onClose}
            local onInvitesSent = a1.onInvitesSent or a1.onClose
            v5.onInvitesSent = onInvitesSent
            v6 = createElement(PrivateInvitesPickerContainer, v5)
        else
            local v7, v8, v9

            if a1.activePage.type ~= "playtestManagement" then
                local entryContext
                local createElement_6 = React.createElement
                v7 = {}
                local createElement_7 = React.createElement
                v8 = {}
                local createElement_8 = React.createElement
                v9 = {}
                local v10 = {
                    showPreviewButton = false,
                    isPillMenu = true,
                    initialPage = page,
                    initialScreen = BuildAgents,
                }
                v10.target = target or a1.target
                v10.subagentTaskState = subagentTaskState
                v10.onClose = a1.onClose
                v10.onOpenChat = a1.onOpenChat

                if not FFlagBuildExperienceAdsAndRobuxTelemetry then
                    entryContext = nil
                else
                    local activePage_4 = a1.activePage
                    entryContext = if activePage_4 == nil then
                        nil
                    else
                        if activePage_4.type ~= "creator-credit" then
                            nil
                        else
                            activePage_4.entryContext
                end

                v10.usageEntryContext = entryContext
                v9.screenProps = v10
                v8.Navigator = createElement_8(u213, v9)
                v7.Content = createElement_7(
                    View,
                    {tag = "size-full margin-top-large"},
                    v8
                )
                v6 = createElement_6(
                    View,
                    {ZIndex = 10, tag = "size-full bg-surface-0", testId = "build-pill-menu-page-view"},
                    v7
                )
            else
                local createElement_2 = React.createElement
                v7 = {}
                local createElement_3 = React.createElement
                v8 = {}
                local createElement_4 = React.createElement
                v9 = {
                    testId = "BuildPillMenu.playtestInviteManagement.Page",
                    title = privateInvitesPageTitle,
                    onClose = a1.onClose,
                }
                local createElement_5 = React.createElement
                local v11 = {universeId = a1.target.universeId}
                local onOpenInvitePicker = a1.onOpenInvitePicker or a1.onClose
                v11.onOpenInvitePicker = onOpenInvitePicker
                v9.content = createElement_5(PrivateInvitesManagementContainer, v11)
                v8.Management = createElement_4(OverflowMenuPageShell, v9)
                v7.Content = createElement_3(
                    View,
                    {tag = "size-full margin-top-large"},
                    v8
                )
                v6 = createElement_2(
                    View,
                    {
                        ZIndex = 10,
                        tag = "size-full bg-surface-0",
                        testId = "build-pill-menu-playtest-management",
                    },
                    v7
                )
            end
        end

        local createPortal = ReactRoblox.createPortal
        local createElement_9 = React.createElement
        local v12 = {
            ClipToDeviceSafeArea = false,
            IgnoreGuiInset = true,
            Name = "BuildExperiencePillMenuPage",
            DisplayOrder = DisplayOrder,
            ref = u13,
            ScreenInsets = Enum.ScreenInsets.None,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        }
        local v13 = {CompositionStyleSheet = React.createElement(BuildExperienceCompositionStyleSheet)}
        v13.Page = if v2 == nil then
            if FFlagBuildExperiencePageImpressions then
                nil
            else
                if a1.activePage.type ~= "invitePicker" then v6 else nil
        else
            React.createElement(
                OverlayProvider,
                {gui = v2},
                {Page = v6}
            )

        return createPortal(createElement_9("ScreenGui", v12, v13), Parent)
    end

    return nil
end)