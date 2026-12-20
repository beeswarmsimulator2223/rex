-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.BuildOverflowMenuScreens
-- Decompile time: 44.29 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration)

local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceAnalytics = SharedFlags.FFlagBuildExperienceAnalytics
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local View = Foundation.View
local AudienceConfigurationContent = require(BuildExperience.Components.GameConfigurations.AudienceConfigurationContent.AudienceConfigurationContent)
local PrivateInvitesPickerContainer = require(BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerContainer)
local PrivateInvitesPickerHost = require(BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerHost)
local PrivateInvitesManagementContainer = require(BuildExperience.Components.GameConfigurations.PrivateInvitesManagement.PrivateInvitesManagementContainer)
local BuildOverflowMenuPage = require(script.Parent.BuildOverflowMenuPage)
local OverflowMenuPageShell = require(script.Parent.OverflowMenuPageShell)
local TitleDescriptionPage = require(BuildExperience.Components.TitleDescriptionPage.TitleDescriptionPage)
local MediaSelectionPage = require(BuildExperience.Components.MediaSelectionPage.MediaSelectionPage)
local MonetizationPageContainer = require(BuildExperience.Components.MonetizationPage.MonetizationPageContainer)
local FFlagBuildPublishNavigationSheet = require(BuildExperience.Flags.FFlagBuildPublishNavigationSheet)
local FFlagBuildExperiencePageImpressions = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)
local useBuildPageImpression = require(BuildExperience.Telemetry.useBuildPageImpression)
local BuildNavigationParams = require(BuildExperience.utils.BuildNavigationParams)
local useNavigationFocus = Navigation.useNavigationFocus
local GameInfoUtils = require(BuildExperience.utils.GameInfoUtils)

require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)

local useBuildPageLayout = require(BuildExperience.utils.useBuildPageLayout)
local useOnScreenKeyboardVisible = require(BuildExperience.utils.useOnScreenKeyboardVisible)
local useTokens = Foundation.Hooks.useTokens
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)
local FFlagBuildExperienceChatOpenId = require(BuildExperience.Flags.FFlagBuildExperienceChatOpenId)
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)
local u134 = {
    BuildPublish = "BuildPublish",
    BuildSettings = "BuildSettings",
    BuildAudience = "BuildAudience",
    BuildPrivateInvitesPicker = "BuildPrivateInvitesPicker",
    BuildPlaytestInviteManagement = "BuildPlaytestInviteManagement",
    BuildTitleDescription = "BuildTitleDescription",
    BuildVersionTitleDescription = "BuildVersionTitleDescription",
    BuildMediaSelection = "BuildMediaSelection",
    BuildMonetization = "BuildMonetization",
    BuildStats = "BuildStats",
}
local v1 = {publish = u134.BuildPublish, settings = u134.BuildSettings}

if FFlagBuildExperienceMonetizationNativeUI then
    v1.monetization = u134.BuildMonetization
end

if FFlagBuildExperienceAnalytics then
    v1.stats = u134.BuildStats
end

local function normalizeTarget(a1) -- Line: 88; upvalues: FFlagBuildExperienceChatOpenId (val)
    if a1 == nil then
        return nil
    end

    return {
        universeId = a1.universeId,
        placeId = a1.placeId,
        sessionId = a1.sessionId,
        experienceName = a1.experienceName,
        gameIcon = a1.gameIcon,
        isNewGameTarget = a1.isNewGameTarget,
        chatOpenId = if not FFlagBuildExperienceChatOpenId then nil else a1.chatOpenId,
    }
end

local function getTargetWithGameInfo(a1, a2, a3) -- Line: 104; upvalues: GameInfoUtils (val); types: a3: string
    if a1 == nil then
        return a1
    end

    local v1 = if not GameInfoUtils.isGameInfoReady(a2) then nil else a2
    local creator = if not v1 then nil else v1.creator
    local v2 = GameInfoUtils.getGameInfoName(a2)
    local v3 = {universeId = a1.universeId}
    local placeId = a1.placeId or (if not v1 then nil else tonumber(v1.rootPlaceId))
    v3.placeId = placeId
    v3.sessionId = a1.sessionId
    v3.experienceName = v2
    v3.description = if not v1 then a3 else v1.description or ""
    v3.creatorName = if not creator then
        a3
    else
        if creator.name == "" then a3 else creator.name
    v3.gameIcon = a1.gameIcon
    v3.isCreatorVerified = if not creator then false else creator.hasVerifiedBadge == true
    v3.isNewGameTarget = a1.isNewGameTarget

    return v3
end

local function BuildFullscreenPage(a1)
    -- Line: 134
    -- upvalues: useBuildPageLayout (val), React (val), FullscreenPageWithSafeArea (val)
    -- types: a1: table
    local v1 = useBuildPageLayout()
    local createElement = React.createElement
    local v2 = {
        includeStatusBar = true,
        BackgroundColor3 = v1.tokens.Color.Surface.Surface_0.Color3,
        BackgroundTransparency = v1.tokens.Color.Surface.Surface_0.Transparency,
    }
    local shouldIncludeBottomBar = v1.shouldIncludeBottomBar and a1.hideBottomBar ~= true
    v2.includeBottomBar = shouldIncludeBottomBar

    return createElement(
        FullscreenPageWithSafeArea,
        v2,
        {Page = a1.pageContent}
    )
end

local function BuildSheetPage(a1) -- Line: 147; upvalues: useTokens (val), React (val), View (val); types: a1: table
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "size-full",
            BackgroundColor3 = v1.Color.Surface.Surface_0.Color3,
            BackgroundTransparency = v1.Color.Surface.Surface_0.Transparency,
        },
        {Page = a1.pageContent}
    )
end

local function ConfigurationScreen(a1, a2, a3)
    -- Line: 159
    -- upvalues: useLocalization (val), LocalizationStrings (val), normalizeTarget (val), BuildNavigationParams (val)
    -- upvalues: FFlagBuildExperiencePageImpressions (val), useBuildPageImpression (val), GameInfoUtils (val)
    -- upvalues: getTargetWithGameInfo (val), React (val), u134 (val), FFlagBuildExperienceMonetizationNativeUI (val)
    -- upvalues: BuildOverflowMenuPage (val), BuildSheetPage (val), BuildFullscreenPage (val)
    -- upvalues: PrivateInvitesPickerHost (val), BuildExperience (val)
    -- types: a1: table, a2: string, a3: string
    local v1, v2
    local loading = useLocalization({loading = LocalizationStrings.BUILD_MENU_LOADING}).loading
    local navigation = a1.navigation
    local screenProps = a1.screenProps

    if not screenProps then
        screenProps = {}
    end

    local v3 = normalizeTarget(BuildNavigationParams.getTarget(navigation) or screenProps.target)

    if FFlagBuildExperiencePageImpressions then
        useBuildPageImpression(a2, v3)
    end

    local u37 = GameInfoUtils.useGameInfo(if not v3 then nil else v3.universeId)
    local u47 = getTargetWithGameInfo(v3, u37, loading)
    local v4, u52 = React.useState(false)
    local v5, u57 = React.useState(false)

    if FFlagBuildExperiencePageImpressions then
        v1 = v5

        if v1 then
            v1 = false

            if u47 ~= nil then
                v1 = u47.placeId ~= nil
            end
        end

        useBuildPageImpression("version-history", u47, v1)
    end

    local useCallback = React.useCallback
    local v6 = {navigation, screenProps.onClose}
    local u88 = useCallback(
        function() -- Line: 182; upvalues: screenProps (val), navigation (val)
            if screenProps.onClose then
                screenProps.onClose()
                return
            end

            navigation.goBack()
        end,
        v6
    )
    local useCallback_2 = React.useCallback
    v1 = {navigation, screenProps.onOpenAudiencePage, u47}
    local v7 = useCallback_2(
        function() -- Line: 189; upvalues: screenProps (val), navigation (val), u134 (upval), u47 (val)
            if screenProps.onOpenAudiencePage then
                screenProps.onOpenAudiencePage()
                return
            end

            navigation.navigate(
                u134.BuildAudience,
                {target = u47}
            )
        end,
        v1
    )
    local useCallback_3 = React.useCallback
    local v8 = {u37, navigation, screenProps.onOpenTitleDescriptionPage, u47}
    v6 = useCallback_3(
        function()
            -- Line: 198
            -- upvalues: GameInfoUtils (upval), u37 (val), screenProps (val), navigation (val), u134 (upval), u47 (val)
            if not GameInfoUtils.isTitleDescriptionReady(u37) then
                return
            end

            if screenProps.onOpenTitleDescriptionPage then
                screenProps.onOpenTitleDescriptionPage()
                return
            end

            navigation.navigate(
                u134.BuildTitleDescription,
                {target = u47}
            )
        end,
        v8
    )
    local useCallback_4 = React.useCallback
    local v9 = {navigation, screenProps.onOpenMediaSelectionPage, u47}
    v1 = useCallback_4(
        function() -- Line: 210; upvalues: screenProps (val), navigation (val), u134 (upval), u47 (val)
            if screenProps.onOpenMediaSelectionPage then
                screenProps.onOpenMediaSelectionPage()
                return
            end

            navigation.navigate(
                u134.BuildMediaSelection,
                {target = u47}
            )
        end,
        v9
    )
    local useCallback_5 = React.useCallback
    local v10 = {navigation, screenProps.onOpenVersionTitleDescriptionPage, u47}
    v8 = useCallback_5(
        function() -- Line: 219; upvalues: u47 (val), screenProps (val), navigation (val), u134 (upval)
            if u47 ~= nil and u47.placeId ~= nil then
                if screenProps.onOpenVersionTitleDescriptionPage then
                    screenProps.onOpenVersionTitleDescriptionPage()
                    return
                end

                navigation.navigate(
                    u134.BuildVersionTitleDescription,
                    {target = u47}
                )
            end
        end,
        v10
    )
    local useCallback_6 = React.useCallback
    local v11 = {screenProps.onOpenVersionHistory, u47}
    v9 = useCallback_6(
        function() -- Line: 231; upvalues: u47 (val), screenProps (val), u57 (val)
            if u47 ~= nil and u47.placeId ~= nil then
                if screenProps.onOpenVersionHistory then
                    screenProps.onOpenVersionHistory()
                    return
                end

                u57(true)
            end
        end,
        v11
    )

    if not FFlagBuildExperienceMonetizationNativeUI then
        v10 = nil
    else
        v2 = {navigation, u47}
        v10 = React.useCallback(
            function() -- Line: 242; upvalues: navigation (val), u134 (upval), u47 (val)
                navigation.navigate(
                    u134.BuildMonetization,
                    {target = u47}
                )
            end,
            v2
        )
    end

    v11 = React.useCallback(
        function() -- Line: 246; upvalues: u57 (val)
            u57(false)
        end,
        {}
    )
    local v12 = {u88}
    v2 = React.useCallback(
        function() -- Line: 249; upvalues: u57 (val), u88 (val)
            u57(false)
            u88()
        end,
        v12
    )
    local v13 = React.useCallback(
        function() -- Line: 253; upvalues: u52 (val)
            u52(true)
        end,
        {}
    )
    v12 = React.useCallback(
        function() -- Line: 256; upvalues: u52 (val)
            u52(false)
        end,
        {}
    )
    local v14 = {navigation, u47}
    local u178 = React.useCallback(
        function() -- Line: 259; upvalues: navigation (val), u134 (upval), u47 (val)
            navigation.navigate(
                u134.BuildPlaytestInviteManagement,
                {target = u47}
            )
        end,
        v14
    )
    local v15 = {u178}
    local v16 = React.useCallback(
        function() -- Line: 266; upvalues: u52 (val), u178 (val)
            u52(false)
            u178()
        end,
        v15
    )
    v14 = a2 == "settings"

    if u47 ~= nil then
        local createElement = React.createElement
        local v17 = {
            page = a2,
            target = u47,
            testId = a3,
            onClose = u88,
            onOpenAudiencePage = v7,
            onOpenTitleDescriptionPage = v6,
            onOpenMediaSelectionPage = v1,
        }
        v17.onOpenMonetizationPage = if not FFlagBuildExperienceMonetizationNativeUI then
            nil
        else
            if not v14 then nil else v10
        v17.onOpenVersionTitleDescriptionPage = v8
        v17.onOpenVersionHistory = v9
        v17.onOpenPlaytestPicker = if not v14 then nil else v13
        v17.onOpenPlaytestManagement = if not v14 then nil else u178
        v17.showPreviewButton = screenProps.showPreviewButton
        v15 = createElement(BuildOverflowMenuPage, v17)
    else
        v15 = nil
    end

    local v18 = if not screenProps.onClose then
        React.createElement(
            BuildFullscreenPage,
            {pageContent = v15}
        )
    else
        React.createElement(
            BuildSheetPage,
            {pageContent = v15}
        )
    local createElement_4 = React.createElement
    local Fragment = React.Fragment
    local v19 = {Page = v18}
    v19.Picker = if not v4 or u47 == nil then
        nil
    else
        React.createElement(
            PrivateInvitesPickerHost,
            {universeId = u47.universeId, onClose = v12, onInvitesSent = v16}
        )
    v19.VersionHistory = if not v5 or u47 == nil or u47.placeId == nil then
        nil
    else
        React.createElement(
            require(BuildExperience.Components.VersionHistory.VersionHistoryContainer),
            {
                isOpen = true,
                testId = "build-publish-version-history",
                universeId = u47.universeId,
                placeId = u47.placeId,
                sessionId = u47.sessionId,
                onClose = v11,
                onAgentRollbackStarted = v2,
            }
        )

    return createElement_4(Fragment, nil, v19)
end

local function resolveSubPageDismiss(a1, a2)
    -- Line: 340
    -- upvalues: FFlagBuildPublishNavigationSheet (val), BuildNavigationParams (val)
    -- types: a2: function?
    if FFlagBuildPublishNavigationSheet
        and a2 ~= nil
        and BuildNavigationParams.getShouldDismissOnBack(a1) then
        return a2
    end

    return a1.goBack
end

local function BuildTitleDescriptionContent(a1)
    -- Line: 513
    -- upvalues: useLocalization (val), LocalizationStrings (val), GameInfoUtils (val), getTargetWithGameInfo (val)
    -- upvalues: React (val), TitleDescriptionPage (val)
    -- types: a1: table
    local loading = useLocalization({loading = LocalizationStrings.BUILD_MENU_LOADING}).loading
    local v1 = GameInfoUtils.useGameInfo(a1.target.universeId)

    if not GameInfoUtils.isTitleDescriptionReady(v1) then
        return nil
    end

    local v2 = getTargetWithGameInfo(a1.target, v1, loading)

    if v2 == nil then
        return nil
    end

    return React.createElement(
        TitleDescriptionPage,
        {
            universeId = v2.universeId,
            titleText = v2.experienceName or loading,
            descriptionText = v2.description or "",
            onBack = a1.onBack,
            testId = a1.testId,
        }
    )
end

return {
    Screens = u134,
    SCREEN_BY_PAGE = v1,
    BuildPublishScreen = function(a1) -- Line: 330; upvalues: ConfigurationScreen (val); types: a1: table
        return ConfigurationScreen(a1, "publish", "BuildPage.publish.Page")
    end,
    BuildSettingsScreen = function(a1) -- Line: 334; upvalues: ConfigurationScreen (val); types: a1: table
        return ConfigurationScreen(a1, "settings", "BuildPage.settings.Page")
    end,
    BuildMonetizationScreen = function(a1)
        -- Line: 351
        -- upvalues: normalizeTarget (val), BuildNavigationParams (val), FFlagBuildExperiencePageImpressions (val)
        -- upvalues: useBuildPageImpression (val), FFlagBuildPublishNavigationSheet (val)
        -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), FFlagBuildExperienceComposerDictation (val)
        -- upvalues: useNavigationFocus (val), React (val), MonetizationPageContainer (val), BuildSheetPage (val)
        -- upvalues: BuildFullscreenPage (val)
        -- types: a1: table
        local navigation = a1.navigation
        local screenProps = a1.screenProps or {}
        local v1 = normalizeTarget(BuildNavigationParams.getTarget(navigation) or screenProps.target)

        if FFlagBuildExperiencePageImpressions then
            useBuildPageImpression("monetization", v1)
        end

        local onClose = screenProps.onClose
        local goBack = if not FFlagBuildPublishNavigationSheet then
            navigation.goBack
        else
            if onClose == nil then
                navigation.goBack
            else
                if not BuildNavigationParams.getShouldDismissOnBack(navigation) then
                    navigation.goBack
                else
                    onClose
        local v2 = React.createElement(
            MonetizationPageContainer,
            {
                onClose = goBack,
                onComposerActivated = if not FFlagBuildExperienceMonetizationNativeUI then
                    screenProps.onClose or goBack
                else
                    if screenProps.onClose ~= nil then
                        screenProps.onClose or goBack
                    else
                        a1.onComposerActivated or goBack,
                isDictationSurfaceVisible = if not FFlagBuildExperienceComposerDictation then nil else useNavigationFocus(),
                placeId = if v1 == nil then nil else v1.placeId,
                sessionId = if v1 == nil then nil else v1.sessionId,
                universeId = if v1 == nil then nil else v1.universeId,
            }
        )

        if screenProps.onClose then
            return (React.createElement(
                BuildSheetPage,
                {pageContent = v2}
            ))
        end

        return (React.createElement(
            BuildFullscreenPage,
            {pageContent = v2}
        ))
    end,
    BuildStatsScreen = function(a1)
        -- Line: 629
        -- upvalues: useLocalization (val), LocalizationStrings (val), normalizeTarget (val)
        -- upvalues: BuildNavigationParams (val), FFlagBuildExperiencePageImpressions (val)
        -- upvalues: useBuildPageImpression (val), React (val), BuildExperience (val), OverflowMenuPageShell (val)
        -- upvalues: FFlagBuildExperienceEventContextTelemetry (val), BuildSheetPage (val), BuildFullscreenPage (val)
        -- types: a1: table
        local stats = useLocalization({stats = LocalizationStrings.BUILD_MENU_STATS}).stats
        local navigation = a1.navigation
        local screenProps = a1.screenProps

        if not screenProps then
            screenProps = {}
        end

        local u20 = normalizeTarget(BuildNavigationParams.getTarget(navigation) or screenProps.target)

        if FFlagBuildExperiencePageImpressions then
            useBuildPageImpression("stats", u20)
        end

        local useCallback = React.useCallback
        local v1 = {navigation, screenProps.onClose}
        local v2 = useCallback(
            function() -- Line: 641; upvalues: screenProps (val), navigation (val)
                if screenProps.onClose then
                    screenProps.onClose()
                    return
                end

                navigation.goBack()
            end,
            v1
        )
        local useCallback_2 = React.useCallback
        local v3 = {navigation, screenProps.onOpenChat, u20}
        local v4 = useCallback_2(
            function(a1)
                -- Line: 649
                -- upvalues: screenProps (val), navigation (val), BuildNavigationParams (upval), u20 (val)
                -- types: a1: string
                if screenProps.onOpenChat ~= nil then
                    screenProps.onOpenChat(a1)
                    return
                end

                navigation.navigate(
                    BuildNavigationParams.BUILD_CHAT_SCREEN,
                    {target = u20, initialPrompt = a1}
                )
            end,
            v3
        )
        local AnalyticsOverview = require(BuildExperience.Components.Analytics.Overview.AnalyticsOverview)
        v3 = if u20 ~= nil then
            React.createElement(
                OverflowMenuPageShell,
                {
                    testId = "BuildPage.stats.Page",
                    scrollPerformanceIntervalName = "LuaApp_Build_Stats_Scroll",
                    title = stats,
                    onClose = v2,
                    content = React.createElement(
                        AnalyticsOverview,
                        {
                            universeId = u20.universeId,
                            placeId = if not FFlagBuildExperienceEventContextTelemetry then nil else u20.placeId,
                            conversationId = if not FFlagBuildExperienceEventContextTelemetry then nil else u20.sessionId,
                            onOpenChat = v4,
                        }
                    ),
                }
            )
        else
            nil

        if screenProps.onClose then
            return React.createElement(
                BuildSheetPage,
                {pageContent = v3}
            )
        end

        return React.createElement(
            BuildFullscreenPage,
            {pageContent = v3}
        )
    end,
    BuildAudienceScreen = function(a1)
        -- Line: 386
        -- upvalues: useLocalization (val), LocalizationStrings (val), normalizeTarget (val)
        -- upvalues: BuildNavigationParams (val), FFlagBuildExperiencePageImpressions (val)
        -- upvalues: useBuildPageImpression (val), React (val), OverflowMenuPageShell (val)
        -- upvalues: AudienceConfigurationContent (val), BuildSheetPage (val), BuildFullscreenPage (val)
        -- types: a1: table
        local v1 = useLocalization({audience = LocalizationStrings.BUILD_MENU_AUDIENCE})
        local navigation = a1.navigation
        local screenProps = a1.screenProps or {}
        local v2 = normalizeTarget(BuildNavigationParams.getTarget(navigation) or screenProps.target)

        if FFlagBuildExperiencePageImpressions then
            useBuildPageImpression("audience", v2)
        end

        local v3 = {navigation}
        local v4 = React.useCallback(
            function() -- Line: 397; upvalues: navigation (val)
                navigation.goBack()
            end,
            v3
        )
        local v5 = if v2 ~= nil then
            React.createElement(
                OverflowMenuPageShell,
                {
                    testId = "BuildPage.audience.Page",
                    scrollPerformanceIntervalName = "LuaApp_Build_Audience_Scroll",
                    title = v1.audience,
                    onClose = v4,
                    content = React.createElement(
                        AudienceConfigurationContent,
                        {universeId = v2.universeId}
                    ),
                }
            )
        else
            nil

        if screenProps.onClose then
            return React.createElement(
                BuildSheetPage,
                {pageContent = v5}
            )
        end

        return React.createElement(
            BuildFullscreenPage,
            {pageContent = v5}
        )
    end,
    BuildPrivateInvitesPickerScreen = function(a1)
        -- Line: 428
        -- upvalues: normalizeTarget (val), BuildNavigationParams (val), React (val)
        -- upvalues: PrivateInvitesPickerContainer (val)
        -- types: a1: table
        local navigation = a1.navigation
        local screenProps = a1.screenProps

        if not screenProps then
            screenProps = {}
        end

        local v1 = normalizeTarget(BuildNavigationParams.getTarget(navigation) or screenProps.target)
        local useCallback = React.useCallback
        local v2 = {navigation, screenProps.onClose}
        local v3 = useCallback(
            function() -- Line: 433; upvalues: screenProps (val), navigation (val)
                if screenProps.onClose then
                    screenProps.onClose()
                    return
                end

                navigation.goBack()
            end,
            v2
        )

        if v1 == nil then
            return nil
        end

        return React.createElement(
            PrivateInvitesPickerContainer,
            {universeId = v1.universeId, onClose = v3, onInvitesSent = v3}
        )
    end,
    BuildPlaytestInviteManagementScreen = function(a1)
        -- Line: 452
        -- upvalues: useLocalization (val), LocalizationStrings (val), normalizeTarget (val)
        -- upvalues: BuildNavigationParams (val), React (val), OverflowMenuPageShell (val)
        -- upvalues: PrivateInvitesManagementContainer (val), BuildSheetPage (val), BuildFullscreenPage (val)
        -- upvalues: PrivateInvitesPickerHost (val)
        -- types: a1: table
        local pageTitle = useLocalization({pageTitle = LocalizationStrings.PRIVATE_INVITES_PAGE_TITLE}).pageTitle
        local navigation = a1.navigation
        local screenProps = a1.screenProps or {}
        local v1 = normalizeTarget(BuildNavigationParams.getTarget(navigation) or screenProps.target)
        local v2, u25 = React.useState(false)
        local v3 = {navigation}
        local v4 = React.useCallback(
            function() -- Line: 462; upvalues: navigation (val)
                navigation.goBack()
            end,
            v3
        )
        local v5 = React.useCallback(
            function() -- Line: 465; upvalues: u25 (val)
                u25(true)
            end,
            {}
        )
        v3 = React.useCallback(
            function() -- Line: 468; upvalues: u25 (val)
                u25(false)
            end,
            {}
        )
        local v6 = if v1 ~= nil then
            React.createElement(
                OverflowMenuPageShell,
                {
                    testId = "BuildPage.playtestInviteManagement.Page",
                    title = pageTitle,
                    onClose = v4,
                    content = React.createElement(
                        PrivateInvitesManagementContainer,
                        {universeId = v1.universeId, onOpenInvitePicker = v5}
                    ),
                }
            )
        else
            nil
        local v7 = if not screenProps.onClose then
            React.createElement(
                BuildFullscreenPage,
                {pageContent = v6}
            )
        else
            React.createElement(
                BuildSheetPage,
                {pageContent = v6}
            )
        local createElement_5 = React.createElement
        local Fragment = React.Fragment
        local v8 = {Page = v7}
        v8.Picker = if not v2 or v1 == nil then
            nil
        else
            React.createElement(
                PrivateInvitesPickerHost,
                {universeId = v1.universeId, onClose = v3, onInvitesSent = v3}
            )

        return createElement_5(Fragment, nil, v8)
    end,
    BuildTitleDescriptionScreen = function(a1)
        -- Line: 539
        -- upvalues: normalizeTarget (val), BuildNavigationParams (val), FFlagBuildExperiencePageImpressions (val)
        -- upvalues: useBuildPageImpression (val), useOnScreenKeyboardVisible (val), React (val)
        -- upvalues: BuildTitleDescriptionContent (val), FFlagBuildPublishNavigationSheet (val), BuildSheetPage (val)
        -- upvalues: BuildFullscreenPage (val)
        -- types: a1: table
        local v1
        local navigation = a1.navigation
        local screenProps = a1.screenProps or {}
        local v2 = normalizeTarget(BuildNavigationParams.getTarget(navigation) or screenProps.target)

        if FFlagBuildExperiencePageImpressions then
            useBuildPageImpression("title-description", v2)
        end

        local v3 = useOnScreenKeyboardVisible()

        if v2 ~= nil then
            local createElement = React.createElement
            local v4 = {testId = "BuildPage.titleDescription.Page", target = v2}
            local onClose = screenProps.onClose
            v4.onBack = if not FFlagBuildPublishNavigationSheet then
                navigation.goBack
            else
                if onClose == nil then
                    navigation.goBack
                else
                    if not BuildNavigationParams.getShouldDismissOnBack(navigation) then
                        navigation.goBack
                    else
                        onClose
            v1 = createElement(BuildTitleDescriptionContent, v4)
        else
            v1 = nil
        end

        if screenProps.onClose then
            return React.createElement(
                BuildSheetPage,
                {pageContent = v1}
            )
        end

        return React.createElement(
            BuildFullscreenPage,
            {hideBottomBar = v3, pageContent = v1}
        )
    end,
    BuildVersionTitleDescriptionScreen = function(a1)
        -- Line: 568
        -- upvalues: normalizeTarget (val), BuildNavigationParams (val), FFlagBuildExperiencePageImpressions (val)
        -- upvalues: useBuildPageImpression (val), useOnScreenKeyboardVisible (val), React (val), BuildExperience (val)
        -- upvalues: FFlagBuildPublishNavigationSheet (val), BuildSheetPage (val), BuildFullscreenPage (val)
        -- types: a1: table
        local v1
        local navigation = a1.navigation
        local screenProps = a1.screenProps or {}
        local v2 = normalizeTarget(BuildNavigationParams.getTarget(navigation) or screenProps.target)

        if FFlagBuildExperiencePageImpressions then
            useBuildPageImpression("version-title-description", v2)
        end

        local v3 = useOnScreenKeyboardVisible()

        if v2 == nil or v2.placeId == nil then
            v1 = nil
        else
            local createElement = React.createElement
            local VersionTitleDescriptionPageContainer = require(BuildExperience.Components.VersionTitleDescriptionPage.VersionTitleDescriptionPageContainer)
            local v4 = {testId = "BuildPage.versionTitleDescription.Page", placeId = v2.placeId}
            local onClose = screenProps.onClose
            v4.onBack = if not FFlagBuildPublishNavigationSheet then
                navigation.goBack
            else
                if onClose == nil then
                    navigation.goBack
                else
                    if not BuildNavigationParams.getShouldDismissOnBack(navigation) then
                        navigation.goBack
                    else
                        onClose
            v1 = createElement(VersionTitleDescriptionPageContainer, v4)
        end

        if screenProps.onClose then
            return React.createElement(
                BuildSheetPage,
                {pageContent = v1}
            )
        end

        return React.createElement(
            BuildFullscreenPage,
            {hideBottomBar = v3, pageContent = v1}
        )
    end,
    BuildMediaSelectionScreen = function(a1)
        -- Line: 600
        -- upvalues: BuildNavigationParams (val), FFlagBuildExperiencePageImpressions (val)
        -- upvalues: useBuildPageImpression (val), FFlagBuildPublishNavigationSheet (val), React (val)
        -- upvalues: MediaSelectionPage (val), BuildSheetPage (val), BuildFullscreenPage (val)
        -- types: a1: table
        local navigation = a1.navigation
        local screenProps = a1.screenProps or {}
        local v1 = BuildNavigationParams.getTarget(navigation)

        if FFlagBuildExperiencePageImpressions then
            useBuildPageImpression("media-selection", v1)
        end

        local onClose = screenProps.onClose
        local goBack = if not FFlagBuildPublishNavigationSheet then
            navigation.goBack
        else
            if onClose == nil then
                navigation.goBack
            else
                if not BuildNavigationParams.getShouldDismissOnBack(navigation) then
                    navigation.goBack
                else
                    onClose
        local v2 = if v1 == nil then
            nil
        else
            if v1.universeId ~= nil then
                React.createElement(
                    MediaSelectionPage,
                    {onClose = goBack, universeId = v1.universeId}
                )
            else
                nil

        if screenProps.onClose then
            return React.createElement(
                BuildSheetPage,
                {pageContent = v2}
            )
        end

        return React.createElement(
            BuildFullscreenPage,
            {pageContent = v2}
        )
    end,
}