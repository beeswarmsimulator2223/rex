-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.SettingsHub
-- Decompile time: 303.64 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local v1 = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Features = if not FFlagEnableNewBackpack then
    nil
else
    require(CorePackages.Workspace.Packages.System).Features
local v2 = require(CorePackages.Workspace.Packages.AppCommonLib).Symbol
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local IXPService = game:GetService("IXPService")
local TelemetryService = game:GetService("TelemetryService")
local RobloxGui = v1:WaitForChild("RobloxGui")
local v3 = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagResponsiveUnitsDeprecateTenFoot
local u72 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()
local u74 = u72

if u74 then
    u74 = not v3
end

local Roact = require(CorePackages.Packages.Roact)
local Cryo = require(CorePackages.Packages.Cryo)
local Otter = require(CorePackages.Packages.Otter)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local v4 = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).Traversal
local InExperienceMenuReact = require(script.Parent.InExperienceMenuReact)
local InExperienceMenuReactPage = require(script.Parent.Pages.InExperienceMenuReactPage)
local ReactPageSignal = require(script.Parent.ReactPageSignal)
local isAppChatShownBesideSideSheet = require(script.Parent.isAppChatShownBesideSideSheet)
local sideSheetSystemScrimPolicy = require(script.Parent.sideSheetSystemScrimPolicy)
local Utils = require(script.Parent.Integrations.Utils)
local Utility = require(RobloxGui.Modules.Settings.Utility)
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local CachedPolicyService = require(CorePackages.Workspace.Packages.CachedPolicyService)
local PerfUtils = require(RobloxGui.Modules.Common.PerfUtils)
local v5 = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local MouseIconOverrideService = v5.MouseIconOverrideService
local InGameMenu = v5.Constants.InGameMenu
local isSubjectToDesktopPolicies = require(CorePackages.Workspace.Packages.SharedFlags).isSubjectToDesktopPolicies
local SwitchTabHint = require(RobloxGui.Modules.Settings.Components.TabHeader).SwitchTabHint
local MenuBackButton = require(RobloxGui.Modules.Settings.Components.MenuBackButton)
local MenuFrontButton = require(RobloxGui.Modules.Settings.Components.MenuFrontButton)
local MenuButtonsContainer = require(RobloxGui.Modules.Settings.Components.MenuButtons.MenuButtonsContainer)
local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local CapturesPolicy = require(CorePackages.Workspace.Packages.CapturesInExperience).CapturesPolicy
local InExperienceCapabilities = require(CorePackages.Workspace.Packages.InExperienceCapabilities).InExperienceCapabilities
local getCamMicPermissions = require(v1.RobloxGui.Modules.Settings.getCamMicPermissions)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local Stores = require(CorePackages.Workspace.Packages.CoreGuiCommon).Stores
local Signals = require(CorePackages.Packages.Signals)
local createSignal = Signals.createSignal
local AppStyleProvider = require(CorePackages.Packages.UIBlox).App.Style.AppStyleProvider
local Dark = require(CorePackages.Packages.Foundation).Enums.ColorMode.Dark
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local v6 = require(CorePackages.Workspace.Packages.HelpPage)
local leaveGame = require(RobloxGui.Modules.Settings.leaveGame)
local Theme = require(script.Parent.Theme)
local u295 = Theme.color("SETTINGS_SHIELD", Color3.new(0.1607843137254902, 0.1607843137254902, 0.1607843137254902))
local u299 = Theme.transparency("SETTINGS_SHIELD_TRANSPARENCY", 0.2)
local SHIELD_INACTIVE_POSITION = Theme.SHIELD_INACTIVE_POSITION
local SettingsHubCursorOverride = v2.named("SettingsHubCursorOverride")
local u311 = if not u74 then if not Utility:IsSmallTouchScreen() then 26 else 24 else 32
local u317 = game:DefineFastInt("CheckLeaveGameUpsellCooldown", 300)
local u323 = game:DefineFastInt("GetServerChannelRetries", 10)
local v7 = require(CorePackages.Workspace.Packages.SharedFlags)
local Flags = require(script.Parent.Flags)
local u335 = {}
u335.EngineFeatureRbxAnalyticsServiceExposePlaySessionId = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
u335.EngineFeatureTeleportHistoryButtons = game:GetEngineFeature("TeleportHistoryButtons")
u335.EngineFeaturePlayerScriptStatusProperty = game:GetEngineFeature("PlayerScriptStatusProperty")
u335.FFlagPreventHiddenSwitchPage = game:DefineFastFlag("PreventHiddenSwitchPage", false)
u335.FFlagFixDisableTopPaddingError = game:DefineFastFlag("FixDisableTopPaddingError", false)
u335.FFlagWaitPlayerModuleStatus = game:DefineFastFlag("WaitPlayerModuleStatus", false)
u335.FFlagEnableInGameMenuDurationLogger = require(RobloxGui.Modules.Common.Flags.GetFFlagEnableInGameMenuDurationLogger)()
u335.isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled)
u335.GetFFlagRemoveAssetVersionEndpoint = require(RobloxGui.Modules.Flags.GetFFlagRemoveAssetVersionEndpoint)
u335.GetFFlagNewEventIngestPlayerScriptsDimensions = require(RobloxGui.Modules.Flags.GetFFlagNewEventIngestPlayerScriptsDimensions)
u335.GetFFlagReportAbuseMenuEntrypointAnalytics = require(RobloxGui.Modules.Settings.Flags.GetFFlagReportAbuseMenuEntrypointAnalytics)
u335.GetFFlagEnableLeaveGameUpsellEntrypoint = require(RobloxGui.Modules.Settings.Flags.GetFFlagEnableLeaveGameUpsellEntrypoint)
u335.GetFStringInExperienceMenuIXPLayer = require(RobloxGui.Modules.Settings.Flags.GetFStringInExperienceMenuIXPLayer)
u335.GetFStringExitModalIXPLayer = require(RobloxGui.Modules.Settings.Flags.GetFStringExitModalIXPLayer)
u335.GetFStringInExperienceMenuIXPVar = require(RobloxGui.Modules.Settings.Flags.GetFStringInExperienceMenuIXPVar)
u335.FFlagSpatialUIFixMenuPanelChatExclusive = require(RobloxGui.Modules.Settings.Flags.FFlagSpatialUIFixMenuPanelChatExclusive)
u335.FFlagAppChatLeaveMenuHandoffToSideSheet = require(RobloxGui.Modules.Settings.Flags.FFlagAppChatLeaveMenuHandoffToSideSheet)
u335.FFlagRemoveLoadingTimeout = require(RobloxGui.Modules.Flags.FFlagRemoveLoadingTimeout)
u335.FFlagVRFlatPresentationCoreScripts = require(RobloxGui.Modules.Flags.FFlagVRFlatPresentationCoreScripts)
u335.ChromeEnabled = require(CorePackages.Workspace.Packages.Chrome).Enabled()
u335.FFlagRespawnChromeShortcutTelemetry = require(RobloxGui.Modules.Chrome.Flags.FFlagRespawnChromeShortcutTelemetry)
u335.FFlagLocalizeVersionLabels = settings():GetFFlag("LocalizeVersionLabels")
u335.isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
u335.InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
u335.FFlagAddSwitchTabHintsToIEM = v7.FFlagAddSwitchTabHintsToIEM
u335.GetFFlagEnableAppChatInExperience = v7.GetFFlagEnableAppChatInExperience
u335.GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints = v7.GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints
u335.GetFFlagDisplayServerChannel = v7.GetFFlagDisplayServerChannel
u335.FFlagSettingsHubIndependentBackgroundVisibility = v7.getFFlagSettingsHubIndependentBackgroundVisibility()
u335.GetFFlagPackagifySettingsShowSignal = v7.GetFFlagPackagifySettingsShowSignal
u335.FFlagEnableConsoleExpControls = v7.FFlagEnableConsoleExpControls
u335.FFlagIEMTabFocusNav = v7.FFlagIEMTabFocusNav
u335.FFlagIEMFocusNavSupportNewButtons = Flags.FFlagIEMFocusNavSupportNewButtons
u335.FFlagAddUILessMode = v7.FFlagAddUILessMode
u335.FIntAddUILessModeVariant = v7.FIntAddUILessModeVariant
u335.FFlagInExperienceReportClosingBugfix = v7.FFlagInExperienceReportClosingBugfix
u335.FFlagEnableSettingsHubUIDelegateRollout = v7.FFlagEnableSettingsHubUIDelegateRollout
u335.FFlagAddIEMProfilePage = v7.FFlagAddIEMProfilePage
u335.FFlagFixSpatialUICaptures = v7.FFlagFixSpatialUICaptures
u335.FFlagUseUIOverlayForCloudPlay = v7.FFlagUseUIOverlayForCloudPlay
u335.FFlagVoiceRewarmTelemetry = v7.FFlagVoiceRewarmTelemetry
u335.FFlagAddTraversalBackButton = v4.Flags.FFlagAddTraversalBackButton
u335.FFlagAddTraversalHistory = v4.Flags.FFlagAddTraversalHistory
u335.FFlagEnableSystemScrimInSettingsHub = game:DefineFastFlag("EnableSystemScrimInSettingsHub", false)
u335.FFlagSideSheetScrimCoversSafeZone = game:DefineFastFlag("SideSheetScrimCoversSafeZone", false)
u335.FFlagHelpPageIXPExposure = v6.Flags.FFlagHelpPageIXPExposure
u335.FStringHelpPageIXPLayer = v6.Flags.FStringHelpPageIXPLayer
u335.FFlagFixDisabledScrollOnIos = game:DefineFastFlag("FixDisabledScrollOnIos", false)
u335.FFlagAddInviteFriendsIntegration = v7.FFlagAddInviteFriendsIntegration
u335.FFlagIntegrateTraversalHistoryInSideSheet = v7.FFlagIntegrateTraversalHistoryInSideSheet
u335.FFlagMoveTraversalButtonToSideSheet = v7.FFlagMoveTraversalButtonToSideSheet
u335.FFlagShowSwitchServerButton = v7.FFlagShowSwitchServerButton
u335.isExitModalRemoved = require(RobloxGui.Modules.Settings.Flags.isExitModalRemoved)
u335.FFlagEnableExitModalExposure = game:DefineFastFlag("EnableExitModalExposure", false)
u335.FFlagRemoveLeaveGameToHomePage = game:DefineFastFlag("RemoveLeaveGameToHomePage", false)
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local v8 = game:GetService("ContentProvider")
local StarterGui = game:GetService("StarterGui")
local StarterPlayer = game:GetService("StarterPlayer")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local VRService = game:GetService("VRService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local GameSettings = UserSettings().GameSettings
local ExperienceMenuSessionManagerInstance = require(CorePackages.Workspace.Packages.InExperienceSessionization).ExperienceMenuSessionManagerInstance
local u606 = nil

pcall(function() -- Line: 186; upvalues: u606 (ref)
    u606 = game:GetService("PlatformService")
end)

local u610 = nil
pcall(function() -- Line: 189; upvalues: u610 (ref)
    u610 = game:GetService("PlatformFriendsService")
end)

local u614 = nil
spawn(function() -- Line: 193; upvalues: u614 (ref), RobloxReplicatedStorage (val)
    u614 = RobloxReplicatedStorage:WaitForChild("GetServerVersion", (1 / 0))
end)

local u618 = nil

if u335.GetFFlagDisplayServerChannel() then
    spawn(function() -- Line: 199; upvalues: u618 (ref), RobloxReplicatedStorage (val)
        u618 = RobloxReplicatedStorage:WaitForChild("GetServerChannel", (1 / 0))
    end)
end

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local BaseUrl = v8.BaseUrl
local u639 = not string.find(BaseUrl, "www.roblox.com")
local DevConsoleMaster = require(RobloxGui.Modules.DevConsoleMaster)
local u644 = nil
local u645 = false
local u646 = nil
local u647 = nil
local SettingsFullScreenTitleBar = require(RobloxGui.Modules.Settings.Components.SettingsFullScreenTitleBar)
local MenuLeaveGameTelemetryConfig = require(RobloxGui.Modules.Settings.Analytics.MenuLeaveGameTelemetryConfig)
local MenuResetCharacterTelemetryConfig = require(RobloxGui.Modules.Settings.Analytics.MenuResetCharacterTelemetryConfig)
local MenuResumeTelemetryConfig = require(RobloxGui.Modules.Settings.Analytics.MenuResumeTelemetryConfig)
local ReactPageAnalytics = require(RobloxGui.Modules.Settings.Analytics.ReactPageAnalytics)
local v9 = require(CorePackages.Workspace.Packages.GameInvite)
local GameInviteModalManager = v9.GameInviteModalManager
local GameInviteConstants = v9.GameInviteConstants
local CapturesApp = require(RobloxGui.Modules.Captures.CapturesApp)
local getCloudClientService = require(CorePackages.Workspace.Packages.InExperienceCloudPlay).getCloudClientService
local Constants = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local v10 = CachedPolicyService:IsSubjectToChinaPolicies()
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local Constants_2 = require(RobloxGui.Modules.VoiceChat.Constants)
local u733 = game:DefineFastFlag("SettingsHubRaceConditionFix", false)
local u739 = game:DefineFastFlag("FixReportButtonCutOff", false)
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local SettingsShowSignal = if not u335.GetFFlagPackagifySettingsShowSignal() then
    nil
else
    require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local SettingsUtility = if not u335.GetFFlagPackagifySettingsShowSignal() then
    nil
else
    require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsUtility
local u767 = {frequency = 4, dampingRatio = 1}
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local getDidSideSheetOpenWithPeoplePage = InExperienceSideSheet.getDidSideSheetOpenWithPeoplePage
local getHasRoomForPeoplePage = InExperienceSideSheet.getHasRoomForPeoplePage
local getIsPeoplePageOpen = InExperienceSideSheet.getIsPeoplePageOpen
local getSideSheetAnimationDuration = InExperienceSideSheet.getSideSheetAnimationDuration
local getSideSheetDrawerWidth = InExperienceSideSheet.getSideSheetDrawerWidth
local getBesideSideSheetWindowArea = InExperienceSideSheet.getBesideSideSheetWindowArea
local getSideSheetMenuPageHeight = InExperienceSideSheet.getSideSheetMenuPageHeight
local getSideSheetMenuPageWidth = InExperienceSideSheet.getSideSheetMenuPageWidth
local toggleSideSheet = InExperienceSideSheet.toggleSideSheet
local logSidesheetClosed = InExperienceSideSheet.logSidesheetClosed
local shouldDismissPairedSideSheetAfterInvite = InExperienceSideSheet.shouldDismissPairedSideSheetAfterInvite
local Source = InExperienceSideSheet.Analytics.Source
local IntegrationIds = InExperienceSideSheet.Constants.IntegrationIds
local NominalSideSheetWidth = InExperienceSideSheet.Constants.NominalSideSheetWidth
local u797 = InExperienceSideSheet.Flags.FIntSideSheetLoadBehavior
    ~= InExperienceSideSheet.Constants.SideSheetLoadBehavior.Startup
local getSideSheetVisibility = InExperienceSideSheet.getSideSheetVisibility
local v11 = InExperienceSideSheet.setupInGameMenuPeoplePageActions
local setupMenuBesideSideSheet = InExperienceSideSheet.setupMenuBesideSideSheet
local setupPeoplePageOpenTracking = InExperienceSideSheet.setupPeoplePageOpenTracking
local doesMenuPageCloseSideSheet = InExperienceSideSheet.doesMenuPageCloseSideSheet
local doesMenuStayOpenAloneOnSideSheetRelease = InExperienceSideSheet.doesMenuStayOpenAloneOnSideSheetRelease
local getIsMenuShownBesideSideSheet = InExperienceSideSheet.getIsMenuShownBesideSideSheet
local setIsMenuShownBesideSideSheet = InExperienceSideSheet.setIsMenuShownBesideSideSheet
local getWindowShownBesideSideSheet = InExperienceSideSheet.getWindowShownBesideSideSheet
local setDidSideSheetOpenWithPeoplePage = InExperienceSideSheet.setDidSideSheetOpenWithPeoplePage
local setWindowShownBesideSideSheet = InExperienceSideSheet.setWindowShownBesideSideSheet
local closePeoplePageWhenNoRoomBesideSideSheet = InExperienceSideSheet.closePeoplePageWhenNoRoomBesideSideSheet
local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = InExperienceSideSheet.Flags.FFlagSideSheetOpenPeoplePage
local FFlagClosePeoplePageWhenNoRoomBesideSideSheet = InExperienceSideSheet.Flags.FFlagClosePeoplePageWhenNoRoomBesideSideSheet
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local GetSwitchServerStore = require(CorePackages.Workspace.Packages.SwitchServer).GetSwitchServerStore
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch

require(RobloxGui.Modules.Settings.ReactPageFactory)

local u850 = u335.FFlagLocalizeVersionLabels or v10
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)

local function v12(a1, a2) -- Line: 307; upvalues: RobloxTranslator (val)
    if not RobloxTranslator then
        return a2
    end

    local success, err = pcall(RobloxTranslator.FormatByKey, RobloxTranslator, a1)

    if success then
        return err
    end

    return a2
end

local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local v13 = GuiService:GetGuiInset()
local u875 = UDim2.new(0, 0, 0, -v13.Y)
local u881 = UDim2.new(1, 0, 1, v13.Y)

local function v14() -- Line: 323; upvalues: u646 (ref), u614 (ref)
    if u646 then
        return u646
    end

    if not u614 then
        repeat
            wait()
        until u614
    end

    u646 = u614:InvokeServer()

    return u646
end

local function GetServerChannelBlocking() -- Line: 336; upvalues: u647 (ref), u323 (val), u618 (ref)
    if u647 then
        return u647
    end

    local v1 = u323

    if not u618 then
        repeat
            task.wait()

            v1 = v1 - 1
        until u618 or v1 == 0
    end

    if not u618 then
        warn("GetServerChannelRemote not available")

        u647 = "Unknown"
    else
        u647 = u618:InvokeServer()
    end

    return u647
end

local function v15() -- Line: 357; upvalues: u335 (val), HttpRbxApiService (val), HttpService (val)
    if u335.GetFFlagRemoveAssetVersionEndpoint() then
        return game.PlaceVersion
    end

    local PlaceVersion = game.PlaceVersion
    pcall(function() -- Line: 364; upvalues: HttpRbxApiService (upval), HttpService (upval), PlaceVersion (ref)
        local Async = HttpRbxApiService:GetAsync((string.format("assets/%d/versions", game.PlaceId)))
        local VersionNumber = (HttpService:JSONDecode(Async))[1].VersionNumber
        PlaceVersion = string.format("%s (Latest: %d)", PlaceVersion, VersionNumber)
    end)

    return PlaceVersion
end

local function createReactPage(a1) -- Line: 374; upvalues: Create (val); types: a1: userdata?
    return Create("Frame")({
        Name = "InExperienceMenuPage",
        BackgroundTransparency = 1,
        Visible = false,
        Size = UDim2.fromScale(0, 0),
        Parent = a1,
    })
end

local function CreateSettingsHub()
    -- Line: 385
    -- upvalues: u335 (val), RobloxGui (val), SettingsShowSignal (val), Utility (val), SettingsUtility (val)
    -- upvalues: Constants_2 (val), Stores (val), RbxAnalyticsService (val), ReactPageAnalytics (val)
    -- upvalues: createReactPage (val), isSideSheetEnabled (val), Theme (val), default (val), getCamMicPermissions (val)
    -- upvalues: Otter (val), RobloxTranslator (val), u733 (val), StarterGui (val), InExperienceSideSheet (val)
    -- upvalues: createSignal (val), TelemetryService (val), MenuLeaveGameTelemetryConfig (val)
    -- upvalues: MenuResetCharacterTelemetryConfig (val), Constants (val), MenuResumeTelemetryConfig (val)
    -- upvalues: ReactRoblox (val), React (val), MenuButtonsContainer (val), Flags (val), GuiService (val), Create (val)
    -- upvalues: u881 (val), u875 (val), SHIELD_INACTIVE_POSITION (val), u299 (val), u295 (val), u311 (val), u74 (val)
    -- upvalues: u850 (val), GetServerChannelBlocking (val), u646 (ref), u614 (ref), RunService (val)
    -- upvalues: HttpRbxApiService (val), HttpService (val), CachedPolicyService (val), BaseUrl (val), u639 (val)
    -- upvalues: StarterPlayer (val), Players (val), Roact (val), RoactAppExperiment (val), IXPService (val)
    -- upvalues: AppStyleProvider (val), Dark (val), MenuBackButton (val), MenuFrontButton (val), InGameMenu (val)
    -- upvalues: AppFonts (val), u767 (val), UserInputService (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: getSideSheetVisibility (val), getHasRoomForPeoplePage (val), doesMenuPageCloseSideSheet (val)
    -- upvalues: Source (val), CorePackages (val), InExperienceAppChatModal (val), sideSheetSystemScrimPolicy (val)
    -- upvalues: toggleSideSheet (val), logSidesheetClosed (val), FoundationProvider (val), Foundation (val)
    -- upvalues: Utils (val), SwitchTabHint (val), isSubjectToDesktopPolicies (val), SettingsFullScreenTitleBar (val)
    -- upvalues: FFlagSideSheetOpenPeoplePage (val), getDidSideSheetOpenWithPeoplePage (val), getIsPeoplePageOpen (val)
    -- upvalues: setIsMenuShownBesideSideSheet (val), getSideSheetAnimationDuration (val), getSideSheetDrawerWidth (val)
    -- upvalues: u797 (val), NominalSideSheetWidth (val), getSideSheetMenuPageWidth (val)
    -- upvalues: getBesideSideSheetWindowArea (val), FFlagClosePeoplePageWhenNoRoomBesideSideSheet (val)
    -- upvalues: closePeoplePageWhenNoRoomBesideSideSheet (val), VRService (val), getSideSheetMenuPageHeight (val)
    -- upvalues: getIsMenuShownBesideSideSheet (val), Signals (val), GameSettings (val), DevConsoleMaster (val)
    -- upvalues: u72 (val), u739 (val), Cryo (val), IXPServiceWrapper (val), ExperienceMenuSessionManagerInstance (val)
    -- upvalues: ReactPageSignal (val), MouseIconOverrideService (val), SettingsHubCursorOverride (val), u317 (val)
    -- upvalues: TweenService (val), PerfUtils (val), ContextActionService (val), u644 (ref), ChatSelector (val)
    -- upvalues: FFlagEnableNewBackpack (val), Features (val), u645 (ref), doesMenuStayOpenAloneOnSideSheetRelease (val)
    -- upvalues: getWindowShownBesideSideSheet (val), IntegrationIds (val), setWindowShownBesideSideSheet (val)
    -- upvalues: u610 (ref), u606 (ref), setDidSideSheetOpenWithPeoplePage (val), GameInviteModalManager (val)
    -- upvalues: GameInviteConstants (val), shouldDismissPairedSideSheetAfterInvite (val)
    -- upvalues: InExperienceCapabilities (val), CapturesPolicy (val), getCloudClientService (val), isSpatial (val)
    -- upvalues: CapturesApp (val), isPioneerLaunch (val), GetSwitchServerStore (val), leaveGame (val)
    -- upvalues: isAppChatShownBesideSideSheet (val), InExperienceMenuReact (val), InExperienceMenuReactPage (val)
    local CapturesPageWrapper_2, handleNativeExit, showExitModal, u273
    local u0 = {
        Visible = false,
        Active = true,
        Pages = {PageTable = {}},
        MenuStack = {},
        TabHeaders = {},
        BottomBarButtonsComponents = {},
        ResizedConnection = nil,
        BackBarVisibleConnection = nil,
    }

    if u335.EngineFeatureTeleportHistoryButtons then
        u0.FrontBarVisibleConnection = nil
    end

    u0.PreferredTransparencyChangedConnection = nil
    u0.TabConnection = nil
    u0.LeaveGamePage = require(RobloxGui.Modules.Settings.Pages.LeaveGame)
    u0.LeaveGameUpsellPage = if not u335.GetFFlagEnableLeaveGameUpsellEntrypoint() then
        nil
    else
        require(RobloxGui.Modules.Settings.Pages.LeaveGameUpsell.LeaveGameUpsell)
    u0.ResetCharacterPage = require(RobloxGui.Modules.Settings.Pages.ResetCharacter)
    u0.SettingsShowSignal = if not u335.GetFFlagPackagifySettingsShowSignal() then
        Utility:CreateSignal()
    else
        SettingsShowSignal
    local v1 = if not u335.GetFFlagPackagifySettingsShowSignal() then
        Utility:CreateSignal()
    else
        SettingsUtility.CreateSignal()
    u0.CurrentPageSignal = v1
    u0.OpenStateChangedCount = 0
    u0.BottomButtonFrame = nil
    u0.addMenuKeyBindings = nil
    u0.removeMenuKeyBindings = nil

    if u335.FFlagIEMFocusNavSupportNewButtons then
        u0.ResumeMenuButton = nil
    end

    u0.hasMicPermissions = false

    if u335.GetFFlagEnableLeaveGameUpsellEntrypoint() then
        u0.checkedUpsell = false
        u0.leaveGameUpsellProp = Constants_2.PHONE_UPSELL_VALUE_PROP.None
        u0.sessionStartTime = os.time()
    end

    u0.isFetchingMicPermissions = true

    if u335.FFlagAddUILessMode and u335.FIntAddUILessModeVariant ~= 0 then
        u0.uiLessStore = Stores.GetUILessStore(false)
    end

    u0.PageTitleLabel = nil
    u0.PageTitleCloseButton = nil
    u0.PageTitleHeader = nil
    u0.isMuted = nil
    u0.lastVoiceRecordingIndicatorTextUpdated = nil
    u0.playSessionId = ""

    if u335.EngineFeatureRbxAnalyticsServiceExposePlaySessionId then
        u0.playSessionId = RbxAnalyticsService:GetPlaySessionId()
    end

    u0.reactPageAnalytics = ReactPageAnalytics.new()
    local u111 = nil
    local u112 = nil
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "PoppedMenu"
    u0.PoppedMenu = BindableEvent.Event
    u0.ReactPage = nil
    u0.ReactPage = createReactPage()

    local function getCurrentPageName() -- Line: 450; upvalues: u0 (val)
        local CurrentPage = u0.Pages.CurrentPage

        if CurrentPage then
            return CurrentPage.Page.Name
        end

        return nil
    end

    local function shouldShowHubBar(a1) -- Line: 455; upvalues: u0 (val), isSideSheetEnabled (upval)
        local v1 = a1 or u0.Pages.CurrentPage

        if isSideSheetEnabled then
            return v1.ShouldShowHubBar == true
        end

        return v1.ShouldShowBottomBar == true
    end

    local function updatePageTitleHeader(a1) -- Line: 460; upvalues: u0 (val), isSideSheetEnabled (upval)
        local v1 = a1 or u0.Pages.CurrentPage

        if (if not isSideSheetEnabled then
                v1.ShouldShowBottomBar == true
            else
                v1.ShouldShowHubBar == true)
            and a1.TabHeader then
            u0.PageTitleLabel.Text = a1.TabHeader.TabLabel.Title.Text
            return
        end

        u0.PageTitleLabel.Text = ""
    end

    local function setTabHeaderSelection(a1) -- Line: 469; upvalues: u335 (upval)
        if not u335.FFlagIEMTabFocusNav then
            return
        end

        local TabHeader = a1:GetTabHeader()

        if not TabHeader then
            return
        end

        for i, j in a1.FirstSelectableObjects do
            j.NextSelectionUp = TabHeader
            TabHeader.NextSelectionDown = j
        end
    end

    local function updateTabHeaderWrapping() -- Line: 483; upvalues: u335 (upval), u0 (val)
        if not u335.FFlagIEMTabFocusNav then
            return
        end

        for i, j in u0.TabHeaders do
            j.NextSelectionLeft = nil
            j.NextSelectionRight = nil
        end

        local v1 = #u0.TabHeaders

        if v1 < 2 then
            return
        end

        u0.TabHeaders[1].NextSelectionLeft = u0.TabHeaders[v1]
        local v2 = u0.TabHeaders[v1]
        v2.NextSelectionRight = u0.TabHeaders[1]
    end

    local function setBottomBarSelection(a1) -- Line: 495; upvalues: u0 (val), u335 (upval)
        if not u0.BottomButtonFrame and not a1 then
            return
        end

        if u335.FFlagIEMFocusNavSupportNewButtons and u0.ResumeMenuButton then
            a1.PageNextSelectionDown = u0.ResumeMenuButton
        end

        if u335.FFlagIEMTabFocusNav and u0.BottomButtonFrame then
            local TabHeader = a1:GetTabHeader()
            local ResumeMenuButton = u0.ResumeMenuButton

            if ResumeMenuButton then
                local TabHeader_2

                for k, v in pairs(u0.Pages.PageTable) do
                    TabHeader_2 = k:GetTabHeader()

                    if TabHeader_2 then
                        TabHeader_2.NextSelectionUp = ResumeMenuButton
                    end
                end
            end

            for i, j in u0.BottomButtonFrame:GetDescendants() do
                if j:IsA("GuiObject") and j.Selectable then
                    j.NextSelectionDown = TabHeader
                end
            end
        end

        local v1 = nil
        local v2 = nil
        local v3 = a1

        for k2, n in a1.LastSelectableObjects, v1, v2 do
            u0.BottomButtonFrame.SelectionBehaviorUp = Enum.SelectionBehavior.Escape
            u0.BottomButtonFrame.NextSelectionUp = n
            n.NextSelectionDown = v3.PageNextSelectionDown

            if u335.FFlagIEMFocusNavSupportNewButtons then
                for m, i5 in u0.BottomButtonFrame:GetDescendants() do
                    if i5:IsA("GuiObject") and i5.Selectable then
                        i5.NextSelectionUp = n
                    end
                end
            end
        end

        if #v3.LastSelectableObjects < 1 then
            u0.BottomButtonFrame.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
            u0.BottomButtonFrame.NextSelectionUp = nil

            if u335.FFlagIEMFocusNavSupportNewButtons then
                local TabHeader_3

                for i6, i7 in u0.BottomButtonFrame:GetDescendants() do
                    if i7:IsA("GuiObject") and i7.Selectable then
                        TabHeader_3 = if not u335.FFlagIEMTabFocusNav then nil else v3:GetTabHeader()
                        i7.NextSelectionUp = TabHeader_3
                    end
                end
            end
        end
    end

    local function shouldShowBottomBar(a1) -- Line: 549; upvalues: u0 (val), Utility (upval), Theme (upval)
        local v1
        local v2 = a1 or u0.Pages.CurrentPage

        if not Utility:IsPortrait() and not Utility:IsSmallTouchScreen() then
            v1 = false

            if v2 ~= nil then
                v1 = v2.ShouldShowBottomBar == true
            end

            return v1
        end

        if not Theme.AlwaysShowBottomBar() then
            return false
        end

        v1 = false

        if v2 ~= nil then
            v1 = v2.ShouldShowBottomBar == true
        end

        return v1
    end

    local function shouldDisableDefaultScroll(a1) -- Line: 561; upvalues: u0 (val)
        local v1 = a1 or u0.Pages.CurrentPage
        local v2 = false

        if v1 ~= nil then
            v2 = v1.ShouldDisableDefaultScroll == true
        end

        return v2
    end

    local function setBottomBarBindings() -- Line: 566; upvalues: u0 (val)
        if not u0.Visible then
            return
        end

        if u0.addMenuKeyBindings then
            u0.addMenuKeyBindings()
        end

        if u0.BottomButtonFrame then
            u0.BottomButtonFrame.Visible = true
        end
    end

    local function removeBottomBarBindings(a1) -- Line: 580; upvalues: u0 (val)
        if u0.removeMenuKeyBindings then
            u0.removeMenuKeyBindings()
        end

        local OpenStateChangedCount = u0.OpenStateChangedCount

        if a1 then
            delay(
                a1,
                function() -- Line: 586; upvalues: u0 (upval), OpenStateChangedCount (val)
                    if u0.OpenStateChangedCount == OpenStateChangedCount and u0.BottomButtonFrame then
                        u0.BottomButtonFrame.Visible = false
                    end
                end
            )
            return
        end

        if u0.OpenStateChangedCount == OpenStateChangedCount and u0.BottomButtonFrame then
            u0.BottomButtonFrame.Visible = false
        end
    end

    local function hideVoiceUx() -- Line: 599; upvalues: u0 (val)
        local MuteButtonButton = u0.MuteButtonButton

        if MuteButtonButton then
            MuteButtonButton.Visible = false
            MuteButtonButton:Destroy()
        end
    end

    local u132 = false
    local u133 = nil

    local function setupVoiceListeners()
        -- Line: 610
        -- upvalues: u132 (ref), u0 (val), default (upval), getCamMicPermissions (upval), u133 (ref), Otter (upval)
        -- upvalues: RobloxTranslator (upval)
        if game:GetEngineFeature("VoiceChatSupported") and not u132 then
            u132 = true

            local function showUI()
                -- Line: 615
                -- upvalues: u0 (upval), default (upval), getCamMicPermissions (upval), u133 (upval), Otter (upval)
                -- upvalues: RobloxTranslator (upval)
                u0.VoiceRecordingText.Visible = true
                ;(default:getService()).StateChanged:Connect(function(a1, a2) -- Line: 618; upvalues: u0 (upval)
                    if a2 == Enum.VoiceChatState.Joined then
                        u0.VoiceRecordingText.Visible = true
                    end
                end)

                default:SetupParticipantListeners()

                getCamMicPermissions(
                    function(a1) -- Line: 625; upvalues: u0 (upval)
                        u0.hasMicPermissions = a1.hasMicPermissions
                    end,
                    nil,
                    true,
                    "PermissionsButtons.getPermissions"
                )

                u133 = default.muteChanged.Event:Connect(function(a1)
                    -- Line: 629
                    -- upvalues: u0 (upval), Otter (upval), RobloxTranslator (upval)
                    local v1, v2
                    u0.isMuted = a1
                    u0.lastVoiceRecordingIndicatorTextUpdated = tick()

                    u0.voiceRecordingIndicatorTextMotor:setGoal((Otter.instant(0)))

                    if u0.isMuted then
                        local VoiceRecordingText = u0.VoiceRecordingText

                        if RobloxTranslator then
                            v2 = RobloxTranslator
                            local success, err = pcall(RobloxTranslator.FormatByKey, v2, "InGame.CommonUI.Label.MicOff")
                            v1 = if not success then "Mic Off" else err
                        else
                            v1 = "Mic Off"
                        end

                        VoiceRecordingText.Text = v1

                        return
                    end

                    local VoiceRecordingText_2 = u0.VoiceRecordingText

                    if RobloxTranslator then
                        v2 = RobloxTranslator
                        local success_2, err_2 = pcall(RobloxTranslator.FormatByKey, v2, "InGame.CommonUI.Label.MicOnRecording")
                        v1 = if not success_2 then "Mic On (recording audio)" else err_2
                    else
                        v1 = "Mic On (recording audio)"
                    end

                    VoiceRecordingText_2.Text = v1
                end)
            end

            if default.voiceUIVisible then
                showUI()
            end

            default.showVoiceUI.Event:Connect(showUI)

            default.hideVoiceUI.Event:Connect(function() -- Line: 640; upvalues: u0 (upval), u133 (upval)
                u0.VoiceRecordingText.Visible = false
                local MuteButtonButton = u0.MuteButtonButton

                if MuteButtonButton then
                    MuteButtonButton.Visible = false
                    MuteButtonButton:Destroy()
                end

                if u133 then
                    u133:Disconnect()
                end
            end)
        end
    end

    if not u733 then
        setupVoiceListeners()
    end

    function u0.GetRespawnBehaviour(a1) -- Line: 663; upvalues: u0 (val)
        return (u0:GetExperienceControlStore().getCanRespawn(false)),
            u0:GetExperienceControlStore().getCustomRespawnCallback(false)
    end

    u0.RespawnBehaviourChangedEvent = Instance.new("BindableEvent")

    StarterGui:RegisterSetCore(
        "ResetButtonCallback",
        function(a1) -- Line: 669; upvalues: u0 (val), isSideSheetEnabled (upval), InExperienceSideSheet (upval)
            local v1 = false

            if typeof(a1) == "Instance" then
                v1 = a1:IsA("BindableEvent")
            end

            if v1 then
                u0.ResetCharacterPage:SetResetCallback(a1)
            elseif type(a1) ~= "boolean" then
                warn("ResetButtonCallback must be set to a BindableEvent or a boolean")
            else
                u0.ResetCharacterPage:SetResetCallback(a1)
            end

            local v2 = u0:GetExperienceControlStore().getCanRespawn(false)

            if a1 == false then
                u0:GetExperienceControlStore().setCanRespawn(false)

                if isSideSheetEnabled then
                    InExperienceSideSheet.setIsRespawnEnabled(false)
                end
            elseif not v2 then
                if v1 or a1 == true then
                    u0:GetExperienceControlStore().setCanRespawn(true)

                    if isSideSheetEnabled then
                        InExperienceSideSheet.setIsRespawnEnabled(true)
                    end
                end
            end

            if v1 then
                u0:GetExperienceControlStore().setCustomRespawnCallback(a1)
            end

            u0.RespawnBehaviourChangedEvent:Fire(u0:GetExperienceControlStore().getCanRespawn(false), ((u0:GetExperienceControlStore()).getCustomRespawnCallback(false)))
        end
    )

    StarterGui:RegisterGetCore(
        "ResetButtonCallback",
        function() -- Line: 694; upvalues: u0 (val)
            return (u0:GetRespawnBehaviour())
        end
    )

    local setVisibilityInternal = nil
    local u158, u159 = createSignal(true)
    local u162, u163 = createSignal(nil)

    function u0.GetExperienceControlStore(a1)
        -- Line: 704
        -- upvalues: u158 (val), u162 (val), u159 (val), u163 (val), u0 (val), u335 (upval), Constants_2 (upval)
        -- upvalues: TelemetryService (upval), MenuLeaveGameTelemetryConfig (upval)
        -- upvalues: MenuResetCharacterTelemetryConfig (upval), RbxAnalyticsService (upval), Constants (upval)
        -- upvalues: MenuResumeTelemetryConfig (upval)
        return {
            getCanRespawn = u158,
            getCustomRespawnCallback = u162,
            setCanRespawn = u159,
            setCustomRespawnCallback = u163,
            onLeaveGame = function(a1)
                -- Line: 710
                -- upvalues: u0 (upval), u335 (upval), Constants_2 (upval), TelemetryService (upval)
                -- upvalues: MenuLeaveGameTelemetryConfig (upval)
                -- types: a1: string
                if not u0:GetVisibility() then
                    return
                end

                u0:AddToMenuStack(u0.Pages.CurrentPage)

                u0.HubBar.Visible = false

                if not u335.GetFFlagEnableLeaveGameUpsellEntrypoint()
                    or u0.leaveGameUpsellProp == Constants_2.PHONE_UPSELL_VALUE_PROP.None then
                    u0:SwitchToPage(u0.LeaveGamePage, false, nil, true)
                else
                    u0:SwitchToPage(u0.LeaveGameUpsellPage, false)
                end

                TelemetryService:LogCounter(
                    MenuLeaveGameTelemetryConfig,
                    {customFields = {source = a1}}
                )
            end,
            onRespawn = function(a1)
                -- Line: 729
                -- upvalues: u158 (upval), u0 (upval), TelemetryService (upval)
                -- upvalues: MenuResetCharacterTelemetryConfig (upval)
                -- types: a1: string
                if not u158(false) then
                    return
                end

                u0:AddToMenuStack(u0.Pages.CurrentPage)

                u0.HubBar.Visible = false
                u0:SwitchToPage(u0.ResetCharacterPage, false, nil, true)

                TelemetryService:LogCounter(
                    MenuResetCharacterTelemetryConfig,
                    {customFields = {source = a1}}
                )
            end,
            onResume = function(a1)
                -- Line: 744
                -- upvalues: u335 (upval), u0 (upval), RbxAnalyticsService (upval), Constants (upval)
                -- upvalues: TelemetryService (upval), MenuResumeTelemetryConfig (upval)
                -- types: a1: string
                if not u335.FFlagAddUILessMode then
                    u0:SetVisibility(false)
                else
                    u0:SetVisibility(false, nil, nil, nil, a1)
                end

                if u335.FFlagAddUILessMode
                    and u335.FIntAddUILessModeVariant ~= 0
                    and u0.uiLessStore.getUILessModeEnabled(false) then
                    u0.uiLessStore.setUIVisible(false)
                end

                RbxAnalyticsService:SetRBXEventStream(
                    Constants.AnalyticsTargetName,
                    Constants.AnalyticsResumeGameName,
                    Constants.AnalyticsMenuActionName,
                    {
                        source = a1,
                        playsessionid = u0.playSessionId,
                        universeid = tostring(game.GameId),
                    }
                )

                TelemetryService:LogCounter(
                    MenuResumeTelemetryConfig,
                    {customFields = {source = a1}}
                )
            end,
        }
    end

    local function mountMenuButtons()
        -- Line: 776
        -- upvalues: u0 (val), ReactRoblox (upval), React (upval), MenuButtonsContainer (upval), Flags (upval)
        -- upvalues: u335 (upval), GuiService (upval)
        if u0.BottomButtonFrameRoot then
            return
        end

        local ExperienceControlStore = u0:GetExperienceControlStore()
        u0.BottomButtonFrameRoot = ReactRoblox.createRoot(u0.BottomButtonFrame)
        local BottomButtonFrameRoot = u0.BottomButtonFrameRoot
        local createElement = React.createElement
        local v1 = {
            onLeaveGame = ExperienceControlStore.onLeaveGame,
            onRespawn = ExperienceControlStore.onRespawn,
            onResume = ExperienceControlStore.onResume,
            setAddMenuKeyBindings = function(a1) -- Line: 788; upvalues: u0 (upval); types: a1: function
                u0.addMenuKeyBindings = a1
            end,
            setRemoveMenuKeyBindings = function(a1) -- Line: 792; upvalues: u0 (upval); types: a1: function
                u0.removeMenuKeyBindings = a1
            end,
            getVisibility = function() -- Line: 796; upvalues: u0 (upval)
                return u0.GetVisibility()
            end,
            getCanRespawn = ExperienceControlStore.getCanRespawn,
            currentPageChangeSignal = if not Flags.FFlagAddTraversalHistoryReactMenuButtons then nil else u0.CurrentPageSignal,
            setResumeMenuButton = if not u335.FFlagIEMFocusNavSupportNewButtons then
                nil
            else
                function(a1)
                    -- Line: 801
                    -- upvalues: u0 (upval), u335 (upval), GuiService (upval)
                    -- types: a1: userdata?
                    u0.ResumeMenuButton = a1

                    if u335.FFlagIEMFocusNavSupportNewButtons then
                        if not GuiService.SelectedCoreObject
                            or not GuiService.SelectedCoreObject:IsDescendantOf(u0.Shield) then
                            GuiService.SelectedCoreObject = a1
                        end
                    end
                end,
        }

        BottomButtonFrameRoot:render((createElement(MenuButtonsContainer, v1)))
    end

    local function unmountMenuButtons() -- Line: 810; upvalues: u0 (val)
        if u0.BottomButtonFrameRoot then
            u0.BottomButtonFrameRoot:unmount()

            u0.BottomButtonFrameRoot = nil
        end
    end

    local function createGui()
        -- Line: 818
        -- upvalues: Utility (upval), u0 (val), Create (upval), u881 (upval), u875 (upval), RobloxGui (upval)
        -- upvalues: SHIELD_INACTIVE_POSITION (upval), u299 (upval), u295 (upval), u311 (upval), u335 (upval)
        -- upvalues: Theme (upval), u74 (upval), u850 (upval), RobloxTranslator (upval)
        -- upvalues: GetServerChannelBlocking (upval), u646 (upval), u614 (upval), RunService (upval)
        -- upvalues: HttpRbxApiService (upval), HttpService (upval), CachedPolicyService (upval), BaseUrl (upval)
        -- upvalues: u639 (upval), StarterPlayer (upval), Players (upval), RbxAnalyticsService (upval)
        -- upvalues: Constants (upval), GuiService (upval), getCamMicPermissions (upval), default (upval)
        -- upvalues: isSideSheetEnabled (upval), Roact (upval), RoactAppExperiment (upval), IXPService (upval)
        -- upvalues: AppStyleProvider (upval), Dark (upval), MenuBackButton (upval), MenuFrontButton (upval)
        -- upvalues: InGameMenu (upval), AppFonts (upval), Otter (upval), u767 (upval), UserInputService (upval)
        -- upvalues: setVisibilityInternal (ref), FFlagKeepSideSheetOpenBesideMenu (upval)
        -- upvalues: getSideSheetVisibility (upval), getHasRoomForPeoplePage (upval), doesMenuPageCloseSideSheet (upval)
        -- upvalues: Source (upval), CorePackages (upval), InExperienceAppChatModal (upval)
        -- upvalues: sideSheetSystemScrimPolicy (upval), toggleSideSheet (upval), logSidesheetClosed (upval)
        -- upvalues: ReactRoblox (upval), React (upval), FoundationProvider (upval), Foundation (upval), Utils (upval)
        -- upvalues: SwitchTabHint (upval), isSubjectToDesktopPolicies (upval), SettingsFullScreenTitleBar (upval)
        local v1, v2, v3, v4, v5
        local v6 = 0

        if Utility:IsSmallTouchScreen() then
            v6 = 5
        end

        u0.ClippingShield = Create("Frame")({
            Name = "SettingsClippingShield",
            BorderSizePixel = 0,
            ClipsDescendants = true,
            BackgroundTransparency = 1,
            Visible = true,
            ZIndex = 2,
            Size = u881,
            Position = u875,
            Parent = RobloxGui,
        })
        u0.CanvasGroup = Create("CanvasGroup")({
            Name = "CanvasGroup",
            BackgroundTransparency = 1,
            GroupTransparency = 0,
            Visible = false,
            Size = UDim2.fromScale(1, 1),
            Parent = u0.ClippingShield,
        })
        u0.Shield = Create("ImageButton")({
            Name = "SettingsShield",
            BorderSizePixel = 0,
            Visible = false,
            Active = true,
            ZIndex = 2,
            Size = UDim2.new(1, 0, 1, 0),
            Position = SHIELD_INACTIVE_POSITION,
            BackgroundTransparency = u299,
            BackgroundColor3 = u295,
            Parent = u0.ClippingShield,
        })
        u0.VRShield = Create("Frame")({
            Name = "VRBackground",
            BorderSizePixel = 0,
            Visible = false,
            Parent = u0.Shield,
            BackgroundColor3 = u295,
            BackgroundTransparency = u299,
            Position = UDim2.new(0, -4, 0, 24),
            Size = UDim2.new(1, 8, 1, -40),
        })
        local EngineFeature = game:GetEngineFeature("CoreScriptVersionEnabled")

        if not EngineFeature then
            u0.VersionContainer = Create("Frame")({
                Name = "VersionContainer",
                BorderSizePixel = 0,
                AutoLocalize = false,
                ZIndex = 5,
                Visible = false,
                Parent = u0.Shield,
                BackgroundColor3 = u295,
                BackgroundTransparency = u299,
                Position = UDim2.new(0, 0, 1, 0),
                Size = UDim2.new(1, 0, 0, u311),
                AnchorPoint = Vector2.new(0, 1),
            })
        else
            u0.VersionContainer = Create("ScrollingFrame")({
                Name = "VersionContainer",
                BorderSizePixel = 0,
                AutoLocalize = false,
                ScrollBarThickness = 0,
                ZIndex = 5,
                Visible = false,
                Parent = u0.Shield,
                CanvasSize = UDim2.new(0, 0, 0, u311),
                BackgroundColor3 = u295,
                BackgroundTransparency = u299,
                Position = UDim2.new(0, 0, 1, 0),
                Size = UDim2.new(1, 0, 0, u311),
                AnchorPoint = Vector2.new(0, 1),
                ScrollingDirection = Enum.ScrollingDirection.X,
            })
        end

        local u144 = Create("UIListLayout")({
            Name = "VersionContainer",
            Parent = u0.VersionContainer,
            Padding = UDim.new(0, 6),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
        })

        local function addSizeToLabel(a1) -- Line: 928; upvalues: EngineFeature (val), u311 (upval)
            local v1 = UDim2.new(0.2, -6, 1, 0)
            local v2 = EngineFeature and UDim2.new(0, a1.TextBounds.X + 6, 0, u311)
                or v1
            a1.Size = v2
        end

        if u335.GetFFlagDisplayServerChannel() then
            u0.ServerChannelLabel = Create("TextLabel")({
                Name = "ServerChannelLabel",
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                Text = "Server Channel: ...",
                ZIndex = 5,
                Parent = u0.VersionContainer,
                TextColor3 = Color3.new(1, 1, 1),
                TextSize = Theme.textSize(if not u74 then if not Utility:IsSmallTouchScreen() then 20 else 14 else 28),
                Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
            })
            spawn(function()
                -- Line: 947
                -- upvalues: u850 (upval), RobloxTranslator (upval), u0 (upval), GetServerChannelBlocking (upval)
                -- upvalues: EngineFeature (val), u311 (upval)
                local v1
                local v2 = "Server Channel: "

                if u850 then
                    if RobloxTranslator then
                        v1 = RobloxTranslator
                        local success, err = pcall(RobloxTranslator.FormatByKey, v1, "InGame.HelpMenu.Label.ServerChannel")
                        v2 = if not success then "Server Channel: " else err
                    else
                        v2 = "Server Channel: "
                    end
                end

                u0.ServerChannelLabel.Text = v2 .. GetServerChannelBlocking()
                local ServerChannelLabel = u0.ServerChannelLabel
                local v3 = UDim2.new(0.2, -6, 1, 0)
                v1 = EngineFeature
                    and UDim2.new(0, ServerChannelLabel.TextBounds.X + 6, 0, u311)
                    or v3
                ServerChannelLabel.Size = v1
                u0.ServerChannelLabel.TextScaled = not (EngineFeature or u0.ServerChannelLabel.TextFits)
            end)
        end

        u0.ServerVersionLabel = Create("TextLabel")({
            Name = "ServerVersionLabel",
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            Text = "Server Version: ...",
            ZIndex = 5,
            Parent = u0.VersionContainer,
            TextColor3 = Color3.new(1, 1, 1),
            TextSize = Theme.textSize(if not u74 then if not Utility:IsSmallTouchScreen() then 20 else 14 else 28),
            Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
        })
        spawn(function()
            -- Line: 971
            -- upvalues: u850 (upval), RobloxTranslator (upval), u0 (upval), u646 (upval), u614 (upval)
            -- upvalues: EngineFeature (val), u311 (upval)
            local v1
            local v2 = "Server Version: "

            if u850 then
                if RobloxTranslator then
                    v1 = RobloxTranslator
                    local success, err = pcall(RobloxTranslator.FormatByKey, v1, "InGame.HelpMenu.Label.ServerVersion")
                    v2 = if not success then "Server Version: " else err
                else
                    v2 = "Server Version: "
                end
            end

            local ServerVersionLabel = u0.ServerVersionLabel

            if not u646 then
                if not u614 then
                    repeat
                        wait()
                    until u614
                end

                u646 = u614:InvokeServer()
            end

            ServerVersionLabel.Text = v2 .. u646
            local ServerVersionLabel_2 = u0.ServerVersionLabel
            local v3 = UDim2.new(0.2, -6, 1, 0)
            v1 = EngineFeature
                and UDim2.new(0, ServerVersionLabel_2.TextBounds.X + 6, 0, u311)
                or v3
            ServerVersionLabel_2.Size = v1
            u0.ServerVersionLabel.TextScaled = not (EngineFeature or u0.ServerVersionLabel.TextFits)
        end)

        local v7 = "Client Version: "

        if u850 then
            if RobloxTranslator then
                local v8 = RobloxTranslator
                local success, err = pcall(RobloxTranslator.FormatByKey, v8, "InGame.HelpMenu.Label.ClientVersion")
                v7 = if not success then "Client Version: " else err
            else
                v7 = "Client Version: "
            end
        end

        local RobloxVersion = RunService:GetRobloxVersion()
        local success_2, err_2 = pcall(function() -- Line: 987; upvalues: RunService (upval)
            return RunService.ClientGitHash
        end)

        if success_2 then
            RobloxVersion = string.format("%s (%.6s)", RobloxVersion, err_2)
        end

        u0.ClientVersionLabel = Create("TextLabel")({
            Name = "ClientVersionLabel",
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            ZIndex = 5,
            Parent = u0.VersionContainer,
            TextColor3 = Color3.new(1, 1, 1),
            TextSize = Theme.textSize(if not u74 then if not Utility:IsSmallTouchScreen() then 20 else 14 else 28),
            Text = v7 .. RobloxVersion,
            Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
        })
        local ClientVersionLabel = u0.ClientVersionLabel
        local v9 = UDim2.new(0.2, -6, 1, 0)
        local v10 = EngineFeature
            and UDim2.new(0, ClientVersionLabel.TextBounds.X + 6, 0, u311)
            or v9
        ClientVersionLabel.Size = v10
        local ClientVersionLabel_2 = u0.ClientVersionLabel
        local TextFits = EngineFeature or u0.ClientVersionLabel.TextFits
        ClientVersionLabel_2.TextScaled = not TextFits
        u0.PlaceVersionLabel = Create("TextLabel")({
            Name = "PlaceVersionLabel",
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Text = "Place Version: ...",
            ZIndex = 5,
            Parent = u0.VersionContainer,
            TextColor3 = Color3.new(1, 1, 1),
            TextSize = Theme.textSize(if not u74 then if not Utility:IsSmallTouchScreen() then 20 else 14 else 28),
            Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
        })

        local function setPlaceVersionText()
            -- Line: 1024
            -- upvalues: u850 (upval), RobloxTranslator (upval), u0 (upval), u335 (upval), HttpRbxApiService (upval)
            -- upvalues: HttpService (upval), EngineFeature (val), u311 (upval)
            local PlaceVersion_2, v1
            local v2 = "Place Version: "

            if u850 then
                if RobloxTranslator then
                    v1 = RobloxTranslator
                    local success, err = pcall(RobloxTranslator.FormatByKey, v1, "InGame.HelpMenu.Label.PlaceVersion")
                    v2 = if not success then "Place Version: " else err
                else
                    v2 = "Place Version: "
                end
            end

            local PlaceVersionLabel = u0.PlaceVersionLabel

            if not u335.GetFFlagRemoveAssetVersionEndpoint() then
                local PlaceVersion = game.PlaceVersion
                pcall(function()
                    -- Line: 364
                    -- upvalues: HttpRbxApiService (upval), HttpService (upval), PlaceVersion (ref)
                    local Async = HttpRbxApiService:GetAsync((string.format("assets/%d/versions", game.PlaceId)))
                    local VersionNumber = (HttpService:JSONDecode(Async))[1].VersionNumber
                    PlaceVersion = string.format("%s (Latest: %d)", PlaceVersion, VersionNumber)
                end)

                PlaceVersion_2 = PlaceVersion
            else
                PlaceVersion_2 = game.PlaceVersion
            end

            PlaceVersionLabel.Text = v2 .. PlaceVersion_2
            local PlaceVersionLabel_2 = u0.PlaceVersionLabel
            local v3 = UDim2.new(0.2, -6, 1, 0)
            v1 = EngineFeature
                and UDim2.new(0, PlaceVersionLabel_2.TextBounds.X + 6, 0, u311)
                or v3
            PlaceVersionLabel_2.Size = v1
            u0.PlaceVersionLabel.TextScaled = not (EngineFeature or u0.PlaceVersionLabel.TextFits)
        end

        ;(game:GetPropertyChangedSignal("PlaceVersion")):Connect(setPlaceVersionText)
        spawn(setPlaceVersionText)

        if not CachedPolicyService:IsSubjectToChinaPolicies() then
            u0.EnvironmentLabel = Create("TextLabel")({
                Name = "EnvironmentLabel",
                BackgroundTransparency = 1,
                LayoutOrder = 4,
                ZIndex = 5,
                Parent = u0.VersionContainer,
                AnchorPoint = Vector2.new(0.5, 0),
                TextColor3 = Color3.new(1, 1, 1),
                TextSize = Theme.textSize(if not u74 then if not Utility:IsSmallTouchScreen() then 20 else 14 else 28),
                Text = BaseUrl,
                Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                Visible = u639,
            })
            local EnvironmentLabel = u0.EnvironmentLabel
            v1 = UDim2.new(0.2, -6, 1, 0)
            local v11 = EngineFeature
                and UDim2.new(0, EnvironmentLabel.TextBounds.X + 6, 0, u311)
                or v1
            EnvironmentLabel.Size = v11
            local EnvironmentLabel_2 = u0.EnvironmentLabel
            local TextFits_2 = EngineFeature or u0.EnvironmentLabel.TextFits
            EnvironmentLabel_2.TextScaled = not TextFits_2
        end

        if game:GetEngineFeature("GetPlaySessionIdEnabled") then
            local PlaySessionId = game:GetPlaySessionId()

            if PlaySessionId ~= "" then
                v1 = "PlaySessionId: " .. PlaySessionId

                if RobloxTranslator then
                    v1 = RobloxTranslator:FormatByKey(
                        "InGame.HelpMenu.Label.PlaySessionId",
                        {RBX_STR = PlaySessionId}
                    )
                end

                u0.PlaySessionIdLabel = Create("TextLabel")({
                    Name = "PlaySessionIdLabel",
                    BackgroundTransparency = 1,
                    LayoutOrder = 5,
                    ZIndex = 5,
                    Parent = u0.VersionContainer,
                    TextColor3 = Color3.new(1, 1, 1),
                    TextSize = Theme.textSize(if not u74 then if not Utility:IsSmallTouchScreen() then 20 else 14 else 28),
                    Text = v1,
                    Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                })
                local PlaySessionIdLabel = u0.PlaySessionIdLabel
                v2 = UDim2.new(0.2, -6, 1, 0)
                v3 = EngineFeature
                    and UDim2.new(0, PlaySessionIdLabel.TextBounds.X + 6, 0, u311)
                    or v2
                PlaySessionIdLabel.Size = v3
                u0.PlaySessionIdLabel.TextScaled = not u0.PlaySessionIdLabel.TextFits
            end
        end

        local function getOverridesPlayerScripts()
            -- Line: 1086
            -- upvalues: u335 (upval), StarterPlayer (upval), u850 (upval), RobloxTranslator (upval)
            local v1

            if u335.EngineFeaturePlayerScriptStatusProperty then
                local v2 = {
                    [0] = "Unknown",
                    "v3 Custom",
                    "v3 Default",
                    "v1 Custom",
                    "v2 Default",
                    "v2 Custom",
                }
                return v2[StarterPlayer.PlayerModuleStatus]
            end

            local StarterPlayerScripts = StarterPlayer:WaitForChild("StarterPlayerScripts", if not u335.FFlagRemoveLoadingTimeout then nil else (1 / 0))
            local PlayerScriptsLoader = StarterPlayerScripts:FindFirstChild("PlayerScriptsLoader")
            local PlayerModule = StarterPlayerScripts:FindFirstChild("PlayerModule")

            if PlayerModule and PlayerScriptsLoader and not PlayerModule.Archivable then
                local v3

                if PlayerScriptsLoader.Archivable then
                    if not u850 or not RobloxTranslator then
                        return "Possibly Custom"
                    end

                    v3 = RobloxTranslator
                    local success, err = pcall(RobloxTranslator.FormatByKey, v3, "InGame.CommonUI.Label.PossiblyCustom")

                    if success then
                        return err
                    end

                    return "Possibly Custom"
                end

                if not u850 or not RobloxTranslator then
                    return "Default"
                end

                v3 = RobloxTranslator
                local success_2, err_2 = pcall(RobloxTranslator.FormatByKey, v3, "InGame.CommonUI.Label.Default")

                if success_2 then
                    return err_2
                end

                return "Default"
            end

            local CameraScript = StarterPlayerScripts:FindFirstChild("CameraScript")
            local ControlScript = StarterPlayerScripts:FindFirstChild("ControlScript")

            if not CameraScript and not ControlScript then
                if not u850 or not RobloxTranslator then
                    return "Custom"
                end

                v1 = RobloxTranslator
                local success_3, err_3 = pcall(RobloxTranslator.FormatByKey, v1, "InGame.CommonUI.Label.Custom")

                if success_3 then
                    return err_3
                end

                return "Custom"
            end

            if not u850 or not RobloxTranslator then
                return "Custom Old"
            end

            v1 = RobloxTranslator
            local success_4, err_4 = pcall(RobloxTranslator.FormatByKey, v1, "InGame.CommonUI.Label.CustomOld")

            if success_4 then
                return err_4
            end

            return "Custom Old"
        end

        v1 = u0
        local TextLabel_7 = Create("TextLabel")
        v2 = {
            Name = "OverridesPlayerScriptsLabel",
            BackgroundTransparency = 1,
            LayoutOrder = 5,
            Text = "PlayerScripts: ",
            ZIndex = 5,
            Visible = false,
            Parent = u0.VersionContainer,
            AnchorPoint = Vector2.new(0.5, 0),
            TextColor3 = Color3.new(1, 1, 1),
            TextSize = Theme.textSize(if not u74 then if not Utility:IsSmallTouchScreen() then 20 else 14 else 28),
            Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
        }
        v1.OverridesPlayerScriptsLabel = TextLabel_7(v2)

        spawn(function()
            -- Line: 1153
            -- upvalues: RobloxGui (upval), Players (upval), u335 (upval), StarterPlayer (upval), u850 (upval)
            -- upvalues: RobloxTranslator (upval), getOverridesPlayerScripts (val), RbxAnalyticsService (upval)
            -- upvalues: Constants (upval), u0 (upval), u639 (upval), EngineFeature (val), u311 (upval)
            local PlayerPermissionsModule = require(RobloxGui.Modules.PlayerPermissionsModule)

            if not Players.LocalPlayer then
                Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
            end

            if u335.FFlagWaitPlayerModuleStatus and StarterPlayer.PlayerModuleStatus == 0 then
                StarterPlayer:GetPropertyChangedSignal("PlayerModuleStatus"):Wait()
            end

            local v1 = "PlayerScripts: "

            if u850 then
                if RobloxTranslator then
                    local v2 = RobloxTranslator
                    local success, err = pcall(RobloxTranslator.FormatByKey, v2, "InGame.HelpMenu.Label.PlayerScripts")
                    v1 = if not success then "PlayerScripts: " else err
                else
                    v1 = "PlayerScripts: "
                end
            end

            local v3 = getOverridesPlayerScripts()
            local v4 = if not u335.EngineFeaturePlayerScriptStatusProperty then
                v3 == "Default"
            else
                v3 == "v3 Default"

            RbxAnalyticsService:setRBXEventStream(
                Constants.AnalyticsTargetName,
                "player_scripts_status",
                "player_scripts_status_action",
                {
                    defaultPlayerScripts = v4,
                    placeID = tostring(game.PlaceId),
                    rawValue = if not u335.GetFFlagNewEventIngestPlayerScriptsDimensions() then nil else v3,
                    context = if not u335.GetFFlagNewEventIngestPlayerScriptsDimensions() then nil else "IGMv1",
                }
            )

            u0.OverridesPlayerScriptsLabel.Text = v1 .. v3
            u0.OverridesPlayerScriptsLabel.Visible = u639
                or PlayerPermissionsModule.IsPlayerAdminAsync(Players.LocalPlayer)
            local OverridesPlayerScriptsLabel_2 = u0.OverridesPlayerScriptsLabel
            local v5 = UDim2.new(0.2, -6, 1, 0)
            local v6 = EngineFeature
                and UDim2.new(0, OverridesPlayerScriptsLabel_2.TextBounds.X + 6, 0, u311)
                or v5
            OverridesPlayerScriptsLabel_2.Size = v6
            u0.OverridesPlayerScriptsLabel.TextScaled = not (EngineFeature
                or u0.OverridesPlayerScriptsLabel.TextFits)
        end)

        if EngineFeature then
            v1 = "Client CoreScript Version: "

            if u850 then
                if RobloxTranslator then
                    v3 = RobloxTranslator
                    local success_3, err_3 = pcall(RobloxTranslator.FormatByKey, v3, "InGame.HelpMenu.Label.ClientCoreScriptVersion")
                    v1 = if not success_3 then "Client CoreScript Version: " else err_3
                else
                    v1 = "Client CoreScript Version: "
                end
            end

            u0.CoreScriptVersionLabel = Create("TextLabel")({
                Name = "CoreScriptVersionLabel",
                LayoutOrder = 6,
                BackgroundTransparency = 1,
                ZIndex = 5,
                Parent = u0.VersionContainer,
                TextColor3 = Color3.new(1, 1, 1),
                TextSize = Theme.textSize(if not u74 then if not Utility:IsSmallTouchScreen() then 20 else 14 else 28),
                Text = v1 .. RunService:GetCoreScriptVersion(),
                Font = Theme.font(Enum.Font.SourceSans, "SettingsHub"),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
            })
            local CoreScriptVersionLabel = u0.CoreScriptVersionLabel
            v2 = UDim2.new(0.2, -6, 1, 0)
            v3 = EngineFeature
                and UDim2.new(0, CoreScriptVersionLabel.TextBounds.X + 6, 0, u311)
                or v2
            CoreScriptVersionLabel.Size = v3
            local VersionContainer = u0.VersionContainer

            ;(u144:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
                -- Line: 1209
                -- upvalues: VersionContainer (val), u144 (val), u311 (upval)
                VersionContainer.CanvasSize = UDim2.new(0, u144.AbsoluteContentSize.X, 0, u311)
            end)
        end

        v1 = u0
        local TextButton = Create("TextButton")
        v2 = {
            Name = "Modal",
            BackgroundTransparency = 1,
            Modal = true,
            Text = "",
            Selectable = false,
            Position = UDim2.new(0, 0, 1, -1),
            Size = UDim2.new(1, 0, 1, 0),
            Parent = u0.Shield,
        }
        v1.Modal = TextButton(v2)

        if not u335.FFlagSettingsHubIndependentBackgroundVisibility then
            u0.DarkenBackground = Create("Frame")({
                Name = "DarkenBackground",
                BackgroundTransparency = 1,
                ZIndex = u0.Shield.ZIndex - 1,
                BackgroundColor3 = Theme.color("DarkenBackground"),
                Size = UDim2.new(1, 0, 1, 0),
                Parent = u0.ClippingShield,
            })
        else
            v1 = u0
            local ImageButton_2 = Create("ImageButton")
            v2 = {
                Name = "DarkenBackground",
                BackgroundTransparency = 1,
                AutoButtonColor = false,
                Visible = false,
                ZIndex = u0.Shield.ZIndex - 1,
            }
            local Color = if not u335.isInExperienceUIVREnabled then
                Theme.color("DarkenBackground")
            else
                u0.SettingsUIDelegate:getDarkBackgroundTheme().Color
            v2.BackgroundColor3 = Color
            v2.Size = UDim2.new(1, 0, 1, 0)
            v2.Parent = u0.ClippingShield
            v1.DarkenBackground = ImageButton_2(v2)
        end

        v1 = Theme.MenuContainerPosition(u0.SettingsUIDelegate)
        u0.MenuContainer = Create("ImageButton")({
            Name = "MenuContainer",
            ZIndex = u0.Shield.ZIndex,
            BackgroundTransparency = Theme.transparency("MenuContainer", 1),
            BackgroundColor3 = Theme.color("MenuContainer"),
            Position = v1.Position,
            Size = v1.Size,
            AnchorPoint = v1.AnchorPoint,
            AutomaticSize = v1.AutomaticSize,
            Parent = u0.Shield,
        })
        u0.ReactPage.Parent = u0.MenuContainer
        u0.Page = Create("Frame")({
            Name = "Page",
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Parent = u0.MenuContainer,
        })
        u0.Page.SelectionGroup = true
        u0.Page.SelectionBehaviorUp = Enum.SelectionBehavior.Stop
        u0.Page.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
        u0.Page.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
        u0.Page.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
        local Page = u0.Page
        u0.MenuContainerPadding = Create("UIPadding")({Parent = Page})

        if not u74 then
            local Y = GuiService:GetGuiInset().Y
            u0.MenuContainerPadding.PaddingTop = UDim.new(0, 0)
        end

        v2 = Theme.HubPadding()
        u0.MenuContainer.AutoButtonColor = false
        u0.MenuContainerPadding.PaddingLeft = v2.PaddingLeft
        u0.MenuContainerPadding.PaddingRight = v2.PaddingRight
        u0.MenuContainerPadding.PaddingBottom = v2.PaddingBottom
        u0.MenuContainerPadding.PaddingTop = v2.PaddingTop
        local UICorner = Create("UICorner")
        local v12 = {CornerRadius = Theme.MenuContainerCornerRadius, Parent = u0.MenuContainer}

        UICorner(v12)

        getCamMicPermissions(
            function(a1) -- Line: 1310; upvalues: u0 (upval)
                u0.hasMicPermissions = a1.hasMicPermissions
                u0.isFetchingMicPermissions = false
            end,
            nil,
            true
        )

        u0.SettingsShowSignal:connect(function(a1) -- Line: 1316; upvalues: default (upval), u335 (upval), u0 (upval)
            if a1 then
                if not default:IsSeamlessVoice() or default.voiceUIVisible then
                    if default:IsSeamlessVoice() and default.voiceUIVisible then
                        default.Analytics:reportLeaveVoiceButtonEvent("shown", (default:GetConnectDisconnectButtonAnalyticsData(true)))
                    end
                elseif not u335.FFlagVoiceRewarmTelemetry then
                    default.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("shown", (default:GetConnectDisconnectButtonAnalyticsData(true)))
                else
                    local ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData_2,
                        ConnectDisconnectButtonAnalyticsData_3, ConnectDisconnectButtonAnalyticsData_4 = default:GetConnectDisconnectButtonAnalyticsData(true)
                    default.Analytics:reportJoinVoiceButtonEventWithVoiceSessionId("shown", ConnectDisconnectButtonAnalyticsData, ConnectDisconnectButtonAnalyticsData_2, ConnectDisconnectButtonAnalyticsData_3, ConnectDisconnectButtonAnalyticsData_4, default.joinVoiceButtonContext)
                end

                if default:UserVoiceEnabled() and u0.isFetchingMicPermissions then
                    return
                end

                local v1 = default:UserOnlyEligibleForVoice()
                    or default:UserVoiceEnabled() and not u0.hasMicPermissions

                if not v1 then end
            end
        end)

        u0.MenuListLayout = Create("UIListLayout")({
            Name = "MenuListLayout",
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = Page,
        })
        u0.HubBar = Create("ImageLabel")({
            Name = "HubBar",
            BorderSizePixel = 0,
            LayoutOrder = 0,
            BackgroundColor3 = Theme.color("HubBarContainer"),
            BackgroundTransparency = Theme.transparency("HubBarContainerTransparency"),
            ZIndex = u0.Shield.ZIndex + 1,
            AnchorPoint = Vector2.new(0.5, 0),
            Parent = Page,
        })

        if not isSideSheetEnabled then
            Create("Frame")({
                BorderSizePixel = 0,
                BackgroundColor3 = Theme.color("Divider"),
                BackgroundTransparency = Theme.transparency("Divider"),
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 1, 0),
                AnchorPoint = Vector2.new(0, 1),
                Parent = u0.HubBar,
            })
        end

        if isSideSheetEnabled then
            u0.PageTitleHeader = Create("Frame")({
                Name = "PageTitleHeader",
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                Size = UDim2.new(1, 0, 1, 0),
                Parent = u0.HubBar,
                ZIndex = u0.Shield.ZIndex + 1,
            })
            Create("UIPadding")({
                PaddingLeft = UDim.new(0, 12),
                PaddingRight = UDim.new(0, 12),
                Parent = u0.PageTitleHeader,
            })

            u0.PageTitleLabel = Create("TextLabel")({
                Name = "Title",
                BackgroundTransparency = 1,
                Text = "",
                Size = UDim2.new(1, -36, 0, 0),
                Position = UDim2.new(0, 0, 0.5, 0),
                AnchorPoint = Vector2.new(0, 0.5),
                AutomaticSize = Enum.AutomaticSize.Y,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.new(1, 1, 1),
                Font = Theme.font(Enum.Font.SourceSansBold, "Confirmation"),
                FontSize = Theme.fontSize(Enum.FontSize.Size36, "Confirmation"),
                Parent = u0.PageTitleHeader,
            })
        end

        u0.HubBarListLayout = Create("UIListLayout")({
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = u0.HubBar,
        })
        local FFlagMoveTraversalButtonToSideSheet = u335.FFlagMoveTraversalButtonToSideSheet
            and isSideSheetEnabled

        if not u335.FFlagAddTraversalBackButton then
            local v13

            if u335.EngineFeatureTeleportHistoryButtons then
                u0.BackBarRef = Roact.createRef()
                u0.FrontBarRef = Roact.createRef()
                v12 = u0
                local createElement = Roact.createElement
                local Provider = RoactAppExperiment.Provider
                v4 = {}
                local createElement_2 = Roact.createElement
                v13 = {
                    ButtonsFrame = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = -1,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, 0),
                        },
                        {
                            BackButton = if FFlagMoveTraversalButtonToSideSheet then
                                nil
                            else
                                Roact.createElement(
                                    MenuBackButton,
                                    {
                                        LayoutOrder = 1,
                                        BackBarRef = u0.BackBarRef,
                                        HubBar = u0.HubBar,
                                    }
                                ),
                            FrontButton = Roact.createElement(
                                MenuFrontButton,
                                {
                                    LayoutOrder = 2,
                                    FrontBarRef = u0.FrontBarRef,
                                    HubBar = u0.HubBar,
                                }
                            ),
                        }
                    ),
                }
                v4.AppStyleProvider = createElement_2(
                    AppStyleProvider,
                    {style = {themeName = Dark}},
                    v13
                )
                v12.BackBar = createElement(
                    Provider,
                    {value = IXPService},
                    v4
                )

                Roact.mount(u0.BackBar, Page, "BackBar")
            elseif not FFlagMoveTraversalButtonToSideSheet then
                u0.BackBarRef = Roact.createRef()
                v12 = u0
                local createElement_6 = Roact.createElement
                local Provider_2 = RoactAppExperiment.Provider
                v4 = {}
                local createElement_7 = Roact.createElement
                v5 = AppStyleProvider
                v13 = {
                    BackButton = Roact.createElement(
                        MenuBackButton,
                        {BackBarRef = u0.BackBarRef, HubBar = u0.HubBar}
                    ),
                }
                v4.AppStyleProvider = createElement_7(
                    v5,
                    {style = {themeName = Dark}},
                    v13
                )
                v12.BackBar = createElement_6(
                    Provider_2,
                    {value = IXPService},
                    v4
                )

                Roact.mount(u0.BackBar, Page, "BackBar")
            end
        end

        if Utility:IsSmallTouchScreen() then
            u0.HubBar.Size = UDim2.new(0, RobloxGui.AbsoluteSize.X - 100, 0, 50)
            u0.HubBar.Position = UDim2.new(0.5, 0, 0, 6)
        else
            if not u74 then
                u0.HubBar.Size = UDim2.new(0, InGameMenu.HubBarWidth, 0, InGameMenu.HubBarHeight)
            else
                u0.HubBar.Size = UDim2.new(0, 1200, 0, 100)
            end

            u0.HubBar.Position = UDim2.new(0.5, 0, 0.1, 0)
        end

        v12 = u0
        local Frame_8 = Create("Frame")
        local v14 = {BackgroundTransparency = 1}
        local v15 = if not u335.ChromeEnabled then
            UDim2.fromOffset(0, 100)
        else
            UDim2.new(1, 0, 0, 100)
        v14.Size = v15
        v14.Position = UDim2.new(0, 0, 0, 0)
        v14.Parent = u0.HubBar
        v12.VoiceRecordingIndicatorFrame = Frame_8(v14)
        u0.VoiceRecordingText = Create("TextLabel")({
            Text = "",
            Visible = false,
            TextSize = 12,
            BackgroundTransparency = 1,
            Parent = u0.VoiceRecordingIndicatorFrame,
            Position = UDim2.new(0, 60, 0, 0),
            Font = AppFonts.default:getMedium(),
            Size = UDim2.fromScale(1, 1),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextColor3 = Color3.fromRGB(255, 255, 255),
        })

        if Utility:IsSmallTouchScreen() then
            u0.VoiceRecordingText.Size = UDim2.fromScale(1, 1)
            u0.VoiceRecordingText.AnchorPoint = Vector2.new(0, 0)

            if not u335.ChromeEnabled then
                u0.VoiceRecordingText.Position = UDim2.new(0, 60, 0, -60)
            else
                u0.VoiceRecordingText.TextXAlignment = Enum.TextXAlignment.Right
                u0.VoiceRecordingText.Position = UDim2.new(0, 0, 0, -60)
            end
        elseif not u74 then
            u0.VoiceRecordingText.AnchorPoint = Vector2.new(0, 1)

            if not u335.ChromeEnabled then
                u0.VoiceRecordingText.Size = UDim2.new(0, InGameMenu.HubBarWidth, 0, InGameMenu.HubBarHeight)
                u0.VoiceRecordingText.Position = UDim2.new(0.5, 0, 0.1, 0)
            else
                u0.VoiceRecordingText.TextXAlignment = Enum.TextXAlignment.Right
                u0.VoiceRecordingText.Size = UDim2.new(1, 0, 0, 60)
                u0.VoiceRecordingText.Position = UDim2.new(0, 0, 0.1, 0)
            end
        else
            u0.VoiceRecordingText.AnchorPoint = Vector2.new(0, 1)

            if not u335.ChromeEnabled then
                u0.VoiceRecordingText.Size = UDim2.new(0, 1200, 0, 100)
                u0.VoiceRecordingText.Position = UDim2.new(0.5, 0, 0.1, 0)
            else
                u0.VoiceRecordingText.TextXAlignment = Enum.TextXAlignment.Right
                u0.VoiceRecordingText.Size = UDim2.new(1, 0, 0, 100)
                u0.VoiceRecordingText.Position = UDim2.new(0, 0, 0.1, 0)
            end
        end

        u0.voiceRecordingIndicatorTextMotor = Otter.createSingleMotor(0)
        u0.voiceRecordingIndicatorTextMotor:onStep(function(a1) -- Line: 1548; upvalues: u0 (upval)
            u0.VoiceRecordingText.TextTransparency = a1
        end)

        spawn(function() -- Line: 1552; upvalues: RunService (upval), u0 (upval), Otter (upval), u767 (upval)
            RunService:BindToRenderStep(
                "VoiceRecordingIndicator",
                1,
                function() -- Line: 1553; upvalues: u0 (upval), Otter (upval), u767 (upval)
                    if u0.isMuted ~= nil
                        and u0.lastVoiceRecordingIndicatorTextUpdated ~= nil
                        and 5 <= tick() - u0.lastVoiceRecordingIndicatorTextUpdated
                        and u0.isMuted then
                        local v1 = u767
                        u0.voiceRecordingIndicatorTextMotor:setGoal((Otter.spring(1, v1)))
                        u0.voiceRecordingIndicatorTextMotor:start()
                    end
                end
            )
        end)

        u0.PageViewClipper = Create("Frame")({
            Name = "PageViewClipper",
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            LayoutOrder = 1,
            SelectionGroup = true,
            Size = UDim2.new(u0.HubBar.Size.X.Scale, u0.HubBar.Size.X.Offset, 1, -u0.HubBar.Size.Y.Offset - u0.HubBar.Position.Y.Offset - v6),
            Position = UDim2.new(u0.HubBar.Position.X.Scale, u0.HubBar.Position.X.Offset, u0.HubBar.Position.Y.Scale, u0.HubBar.Position.Y.Offset + u0.HubBar.Size.Y.Offset + 1),
            AnchorPoint = Vector2.new(0.5, 0),
            Parent = Page,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            SelectionBehaviorDown = Enum.SelectionBehavior.Escape,
            SelectionBehaviorUp = Enum.SelectionBehavior.Escape,
        })

        if u335.FFlagEnableConsoleExpControls and u335.ChromeEnabled then
            u0.PageViewPadding = Create("UIPadding")({Parent = u0.PageViewClipper})
            local Service = require(RobloxGui.Modules.Chrome.Service)

            ;(Service:onShortcutBarChanged()):connect(function()
                -- Line: 1592
                -- upvalues: Utility (upval), Service (val), u0 (upval), Theme (upval)
                if Utility:IsSmallTouchScreen() and Service:getCurrentShortcutBar():get() ~= nil then
                    u0.PageViewPadding.PaddingBottom = UDim.new(0, Theme.ExtraPageBottomPaddingMobile)
                    return
                end

                u0.PageViewPadding.PaddingBottom = UDim.new(0, 0)
            end)
        end

        u0.PageView = Create("ScrollingFrame")({
            Name = "PageView",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Selectable = false,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 2),
            Size = UDim2.new(1, 0, 1, -20),
            CanvasSize = UDim2.new(1, 0, 1, 0),
            ZIndex = u0.Shield.ZIndex,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = Theme.DefaultScrollBarThickness,
            Parent = u0.PageViewClipper,
        })
        u0.PageView.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
        u0.PageViewInnerFrame = Create("Frame")({
            Name = "PageViewInnerFrame",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Selectable = false,
            LayoutOrder = 1,
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = u0.Shield.ZIndex,
            Parent = u0.PageView,
        })
        local UIPadding_4 = Create("UIPadding")
        local v16 = {PaddingTop = UDim.new(0, 5), Parent = u0.PageViewInnerFrame}

        UIPadding_4(v16)

        u0.InnerCanvasGroupShow = Create("CanvasGroup")({
            Name = "InnerCanvasGroupShow",
            BackgroundTransparency = 1,
            GroupTransparency = 0,
            Visible = false,
            Size = UDim2.fromScale(1, 1),
            Parent = u0.PageViewInnerFrame,
        })
        u0.InnerCanvasGroupHide = Create("CanvasGroup")({
            Name = "InnerCanvasGroupHide",
            BackgroundTransparency = 1,
            GroupTransparency = 0,
            Visible = false,
            Size = UDim2.fromScale(1, 1),
            Parent = u0.PageViewInnerFrame,
        })

        if UserInputService.MouseEnabled then
            u0.PageViewClipper.Size = UDim2.new(u0.HubBar.Size.X.Scale, u0.HubBar.Size.X.Offset, 0.5, -(u0.HubBar.Position.Y.Offset - u0.HubBar.Size.Y.Offset))
        end

        v12 = u0
        local Frame_11 = Create("Frame")
        v14 = {
            Name = "BottomButtonFrame",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Selectable = false,
            SelectionGroup = true,
            Size = u0.HubBar.Size,
            Position = UDim2.new(0.5, -u0.HubBar.Size.X.Offset / 2, 1 - u0.HubBar.Position.Y.Scale - u0.HubBar.Size.Y.Scale, -u0.HubBar.Position.Y.Offset - u0.HubBar.Size.Y.Offset),
            ZIndex = u0.Shield.ZIndex + 1,
            Parent = Page,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        }
        v12.BottomButtonFrame = Frame_11(v14)

        local function u1767(a1)
            -- Line: 1678
            -- upvalues: u335 (upval), setVisibilityInternal (upval), u0 (upval), RbxAnalyticsService (upval)
            -- upvalues: Constants (upval), GuiService (upval)
            if not u335.FFlagAddUILessMode then
                setVisibilityInternal(false)
            else
                setVisibilityInternal(false, nil, nil, nil, a1)
            end

            if u335.FFlagAddUILessMode
                and u335.FIntAddUILessModeVariant ~= 0
                and u0.uiLessStore.getUILessModeEnabled(false) then
                u0.uiLessStore.setUIVisible(false)
            end

            RbxAnalyticsService:SetRBXEventStream(
                Constants.AnalyticsTargetName,
                Constants.AnalyticsResumeGameName,
                Constants.AnalyticsMenuActionName,
                {
                    source = a1,
                    playsessionid = u0.playSessionId,
                    universeid = tostring(game.GameId),
                }
            )

            GuiService.SelectedCoreObject = nil
        end

        if isSideSheetEnabled then
            v16 = u0
            v14 = Utility
            v5 = UDim2.new(0, 40, 0, 40)
            local v17 = UDim2.new(0, 16, 0, 16)
            local v18 = u0
            v16.PageTitleCloseButton = v14:MakeStyledImageButton(
                "PageTitleClose",
                "rbxasset://textures/ui/InspectMenu/x.png",
                v5,
                v17,
                function() -- Line: 1708; upvalues: u1767 (val), Constants (upval)
                    u1767(Constants.AnalyticsResumeXButtonSource)
                end,
                nil,
                v18,
                "DefaultButton"
            )
            u0.PageTitleCloseButton.AnchorPoint = Vector2.new(1, 0.5)
            u0.PageTitleCloseButton.Position = UDim2.new(1, 0, 0.5, 0)
            local Border = u0.PageTitleCloseButton:FindFirstChild("Border")

            if Border then
                Border.Parent = nil
            end

            u0.PageTitleCloseButton.Parent = u0.PageTitleHeader
        end

        if Utility:IsSmallTouchScreen() then
            u0.BottomButtonFrame.Size = UDim2.new(1, 0, 0, 80)
        end

        u0.MenuListLayout = Create("UIListLayout")({
            Padding = UDim.new(0, 12),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = u0.BottomButtonFrame,
        })

        local function recordShieldCloseSourceBesideSideSheet()
            -- Line: 1743
            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u0 (upval), getSideSheetVisibility (upval)
            -- upvalues: getHasRoomForPeoplePage (upval), doesMenuPageCloseSideSheet (upval), Source (upval)
            if FFlagKeepSideSheetOpenBesideMenu
                and u0.Visible
                and getSideSheetVisibility()
                and getHasRoomForPeoplePage() then
                local CurrentPage = u0.Pages.CurrentPage
                local Name = if not CurrentPage then nil else CurrentPage.Page.Name

                if doesMenuPageCloseSideSheet(Name) then
                    return
                end

                u0._sideSheetCloseSource = Source.Shield
            end
        end

        if u335.FFlagEnableSystemScrimInSettingsHub then
            local u1856 = require(CorePackages.Workspace.Packages.SystemScrim).SystemScrimSignalStore(false)

            function v15() -- Line: 1765; upvalues: u335 (upval), InExperienceAppChatModal (upval), u0 (upval)
                return u335.FFlagSettingsHubIndependentBackgroundVisibility
                    and InExperienceAppChatModal:getVisible() and u0.DarkenBackground.Visible
            end

            u1856.backgroundScrimActivated.Event:Connect(function()
                -- Line: 1771
                -- upvalues: u335 (upval), sideSheetSystemScrimPolicy (upval), u0 (upval)
                -- upvalues: InExperienceAppChatModal (upval), toggleSideSheet (upval), logSidesheetClosed (upval)
                -- upvalues: Source (upval), FFlagKeepSideSheetOpenBesideMenu (upval), getSideSheetVisibility (upval)
                -- upvalues: getHasRoomForPeoplePage (upval), doesMenuPageCloseSideSheet (upval), Constants (upval)
                if u335.FFlagSideSheetScrimCoversSafeZone then
                    local v1 = sideSheetSystemScrimPolicy.getScrimTapAction(u0.Visible, u0._isDarkenBackgroundHeldForSideSheet == true, u335.FFlagSettingsHubIndependentBackgroundVisibility and InExperienceAppChatModal:getVisible() and u0.DarkenBackground.Visible)

                    if v1 == "CloseSideSheet" then
                        toggleSideSheet(false)
                        logSidesheetClosed(Source.Shield)

                        return
                    end

                    if v1 == "CloseStandaloneChat" then
                        InExperienceAppChatModal.default:setVisible(false)
                        return
                    end

                    if v1 == "Ignore" then
                        return
                    end
                end

                if FFlagKeepSideSheetOpenBesideMenu
                    and u0.Visible
                    and getSideSheetVisibility()
                    and getHasRoomForPeoplePage() then
                    local CurrentPage = u0.Pages.CurrentPage
                    local Name = if not CurrentPage then nil else CurrentPage.Page.Name

                    if not doesMenuPageCloseSideSheet(Name) then
                        u0._sideSheetCloseSource = Source.Shield
                    end
                end

                u0:GetExperienceControlStore().onResume(Constants.AnalyticsResumeShieldSource)
            end)

            if not u335.FFlagSideSheetScrimCoversSafeZone then
                (u0.Shield:GetPropertyChangedSignal("Visible")):Connect(function()
                    -- Line: 1814
                    -- upvalues: u1856 (val), u0 (upval)
                    u1856.setTransparency(1)
                    u1856.setAutoDismiss(true)
                    u1856.setVisibility(u0.Shield.Visible)
                end)
            else
                u1856.setTransparency(1)
                u1856.setAutoDismiss(false)

                function u0._updateSystemScrimVisibility()
                    -- Line: 1799
                    -- upvalues: u1856 (val), sideSheetSystemScrimPolicy (upval), u0 (upval), u335 (upval)
                    -- upvalues: InExperienceAppChatModal (upval)
                    u1856.setVisibility(sideSheetSystemScrimPolicy.shouldShowSystemScrim(u0.Shield.Visible, u0._isDarkenBackgroundHeldForSideSheet == true, u335.FFlagSettingsHubIndependentBackgroundVisibility and InExperienceAppChatModal:getVisible() and u0.DarkenBackground.Visible))
                end

                ;(u0.Shield:GetPropertyChangedSignal("Visible")):Connect(u0._updateSystemScrimVisibility)
                ;(u0.DarkenBackground:GetPropertyChangedSignal("Visible")):Connect(u0._updateSystemScrimVisibility)
                InExperienceAppChatModal.default.visibilitySignal.Event:Connect(u0._updateSystemScrimVisibility)
                u0._updateSystemScrimVisibility()
            end
        end

        u0.Shield.Activated:Connect(function()
            -- Line: 1822
            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u0 (upval), getSideSheetVisibility (upval)
            -- upvalues: getHasRoomForPeoplePage (upval), doesMenuPageCloseSideSheet (upval), Source (upval)
            -- upvalues: Constants (upval)
            if FFlagKeepSideSheetOpenBesideMenu
                and u0.Visible
                and getSideSheetVisibility()
                and getHasRoomForPeoplePage() then
                local CurrentPage = u0.Pages.CurrentPage
                local Name = if not CurrentPage then nil else CurrentPage.Page.Name

                if not doesMenuPageCloseSideSheet(Name) then
                    u0._sideSheetCloseSource = Source.Shield
                end
            end

            u0:GetExperienceControlStore().onResume(Constants.AnalyticsResumeShieldSource)
        end)

        if u335.FFlagSettingsHubIndependentBackgroundVisibility then
            u0.DarkenBackground.Activated:Connect(function()
                -- Line: 1829
                -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u0 (upval), Source (upval), Constants (upval)
                -- upvalues: toggleSideSheet (upval), logSidesheetClosed (upval), InExperienceAppChatModal (upval)
                if FFlagKeepSideSheetOpenBesideMenu and u0._isDarkenBackgroundHeldForSideSheet then
                    if u0.Visible then
                        u0._sideSheetCloseSource = Source.Shield
                        u0:GetExperienceControlStore().onResume(Constants.AnalyticsResumeShieldSource)

                        return
                    end

                    toggleSideSheet(false)
                    logSidesheetClosed(Source.Shield)

                    return
                end

                u0:GetExperienceControlStore().onResume(Constants.AnalyticsResumeShieldSource)
                InExperienceAppChatModal.default:setVisible(false)
            end)
        end

        if u335.FFlagAddSwitchTabHintsToIEM then
            local function MountSwitchTabHint(a1)
                -- Line: 1850
                -- upvalues: Create (upval), ReactRoblox (upval), React (upval), FoundationProvider (upval)
                -- upvalues: Foundation (upval), Utils (upval), SwitchTabHint (upval)
                -- types: a1: table
                local v1 = Create("Frame")({
                    Name = "SwitchTabHintContainer",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(0, 1),
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = a1.layoutOrder,
                    Parent = a1.parent,
                })
                local v2 = ReactRoblox.createRoot(v1)
                local createElement = React.createElement
                local Fragment = React.Fragment
                local v3 = React.createElement(
                    "UIListLayout",
                    {
                        Name = "SwitchTabHintCenterAlign",
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                )
                local createElement_3 = React.createElement
                local v4 = FoundationProvider
                local v5 = {
                    colorMode = Foundation.Enums.ColorMode.Dark,
                    device = Utils.getDeviceType(),
                }
                local v6 = {}
                local v7 = "SwitchTabHint" .. a1.keycode.Name
                v6[v7] = (React.createElement(
                    SwitchTabHint,
                    {keycode = a1.keycode}
                ))

                v2:render((createElement(Fragment, nil, v3, (createElement_3(v4, v5, v6)))))
            end

            u0.TabHeaderContainer = Create("Frame")({
                Name = "TabHeaderContainer",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Parent = u0.HubBar,
                Visible = not isSideSheetEnabled,
            })
            u0.TabHeaderContainerListLayout = Create("UIListLayout")({
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalFlex = Enum.UIFlexAlignment.Fill,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = u0.TabHeaderContainer,
            })

            MountSwitchTabHint({
                layoutOrder = -999,
                keycode = Enum.KeyCode.ButtonL1,
                parent = u0.TabHeaderContainer,
            })

            MountSwitchTabHint({
                layoutOrder = 999,
                keycode = Enum.KeyCode.ButtonR1,
                parent = u0.TabHeaderContainer,
            })
        end

        v14 = u0
        local ImageLabel_2 = Create("ImageLabel")
        v4 = {
            Name = "HubBarContainer",
            BorderSizePixel = 0,
            ZIndex = u0.Shield.ZIndex + 2,
            BackgroundColor3 = Theme.color("HubBarContainer"),
            BackgroundTransparency = Theme.transparency("HubBarContainerTransparency"),
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
        }
        local TabHeaderContainer = if not u335.FFlagAddSwitchTabHintsToIEM then
            u0.HubBar
        else
            u0.TabHeaderContainer
        v4.Parent = TabHeaderContainer
        v4.Selectable = if not u335.FFlagIEMTabFocusNav then nil else false
        v4.SelectionGroup = if not u335.FFlagIEMTabFocusNav then nil else true
        v4.SelectionBehaviorUp = if not u335.FFlagIEMTabFocusNav then
            nil
        else
            Enum.SelectionBehavior.Stop
        v4.SelectionBehaviorLeft = if not u335.FFlagIEMTabFocusNav then
            nil
        else
            Enum.SelectionBehavior.Stop
        v4.SelectionBehaviorRight = if not u335.FFlagIEMTabFocusNav then
            nil
        else
            Enum.SelectionBehavior.Stop
        v14.HubBarContainer = ImageLabel_2(v4)
        u0.HubBar.ImageTransparency = 1
        u0.HubBarListLayout.Parent = u0.HubBarContainer

        if isSubjectToDesktopPolicies() then
            u0.FullScreenTitleBar = SettingsFullScreenTitleBar.mount(
                {},
                u0.Shield,
                "FullScreenTitleBar"
            )
        end

        local function cameraViewportChanged() -- Line: 1937; upvalues: Theme (upval), Utility (upval)
            Theme.viewportResized()
            Utility:FireOnResized()
        end

        local u2072 = nil

        Theme.viewportResized()
        Utility:FireOnResized()

        if u2072 then
            u2072:disconnect()
        end

        u2072 = ((workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(cameraViewportChanged))
        workspace.Changed:Connect(function(a1)
            -- Line: 1943
            -- upvalues: Theme (upval), Utility (upval), u2072 (ref), cameraViewportChanged (val)
            if a1 == "CurrentCamera" then
                Theme.viewportResized()
                Utility:FireOnResized()

                if u2072 then
                    u2072:disconnect()
                end

                u2072 = (workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(cameraViewportChanged)
            end
        end)
    end

    local function isSideSheetPairedWithPeoplePage()
        -- Line: 1960
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        return FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
    end

    local function shouldUseSideSheetPeoplePageLayout()
        -- Line: 1964
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval)
        return FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
            and getSideSheetVisibility() and getIsPeoplePageOpen()
    end

    local function shouldInsetMenuForSideSheet()
        -- Line: 1970
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval)
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), isSideSheetEnabled (upval), u0 (val)
        -- upvalues: getHasRoomForPeoplePage (upval), doesMenuPageCloseSideSheet (upval)
        if FFlagSideSheetOpenPeoplePage
            and getDidSideSheetOpenWithPeoplePage()
            and getSideSheetVisibility()
            and getIsPeoplePageOpen() then
            return true
        end

        if FFlagKeepSideSheetOpenBesideMenu and isSideSheetEnabled then
            if getSideSheetVisibility() and u0.Visible and getHasRoomForPeoplePage() then
                local CurrentPage = u0.Pages.CurrentPage
                local Name = if not CurrentPage then nil else CurrentPage.Page.Name

                return not doesMenuPageCloseSideSheet(Name)
            end

            return false
        end

        return false
    end

    local function shouldShowSettingsHubModal()
        -- Line: 1985
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u0 (val), shouldInsetMenuForSideSheet (val)
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval)
        if FFlagKeepSideSheetOpenBesideMenu then
            return u0.Visible and not shouldInsetMenuForSideSheet()
        end

        return u0.Visible
            and not (FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                and getSideSheetVisibility() and getIsPeoplePageOpen())
    end

    local function publishIsMenuShownBesideSideSheet()
        -- Line: 1994
        -- upvalues: setIsMenuShownBesideSideSheet (upval), shouldInsetMenuForSideSheet (val)
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval)
        setIsMenuShownBesideSideSheet(shouldInsetMenuForSideSheet() and not (FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage() and getSideSheetVisibility() and getIsPeoplePageOpen()))
    end

    local function getShieldOpenTweenTime(a1)
        -- Line: 2002
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getSideSheetAnimationDuration (upval)
        -- types: a1: number
        if FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage() and getSideSheetVisibility() then
            return getSideSheetAnimationDuration()
        end

        return a1
    end

    local function shouldCloseShieldWithSideSheet(a1)
        -- Line: 2014
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval)
        -- types: a1: boolean?
        if a1 ~= nil then
            return a1
        end

        return FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
            and getSideSheetVisibility() and getIsPeoplePageOpen()
    end

    local function getShieldCloseTweenTime(a1, a2)
        -- Line: 2022
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval), getSideSheetAnimationDuration (upval)
        -- types: a1: number, a2: boolean?
        if not (if a2 == nil then
            FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                and getSideSheetVisibility() and getIsPeoplePageOpen()
        else
            a2) then
            return a1
        end

        return getSideSheetAnimationDuration()
    end

    local function getSideSheetMenuInset()
        -- Line: 2031
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (val)
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval), getSideSheetDrawerWidth (upval)
        -- upvalues: u797 (upval), NominalSideSheetWidth (upval)
        if not (if not FFlagKeepSideSheetOpenBesideMenu then
            FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                and getSideSheetVisibility() and getIsPeoplePageOpen()
        else
            shouldInsetMenuForSideSheet()) then
            return 0
        end

        local v1 = getSideSheetDrawerWidth()

        if u797 and v1 <= 0 then
            return NominalSideSheetWidth
        end

        return v1
    end

    local function constrainMenuWidthForSideSheet(a1)
        -- Line: 2046
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (val)
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval), getSideSheetDrawerWidth (upval)
        -- upvalues: u797 (upval), NominalSideSheetWidth (upval), Theme (upval), getSideSheetMenuPageWidth (upval)
        -- upvalues: RobloxGui (upval)
        -- types: a1: number
        local v1

        if if not FFlagKeepSideSheetOpenBesideMenu then
            FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                and getSideSheetVisibility() and getIsPeoplePageOpen()
        else
            shouldInsetMenuForSideSheet() then
            local v2 = getSideSheetDrawerWidth()
            v1 = if not u797 then v2 else if not (v2 <= 0) then v2 else NominalSideSheetWidth
        else
            v1 = 0
        end

        if v1 <= 0 then
            return a1
        end

        local v3 = Theme.HubPadding()

        return (math.max(150, (math.min(a1, (getSideSheetMenuPageWidth(RobloxGui.AbsoluteSize.X, v1, v3.PaddingLeft.Offset + v3.PaddingRight.Offset))))))
    end

    local function getSideSheetMenuReservedHeight(a1, a2)
        -- Line: 2066
        -- upvalues: Theme (upval)
        -- types: a1: number, a2: number
        local v1 = Theme.HubPadding()
        return a1 + v1.PaddingTop.Offset + v1.PaddingBottom.Offset + a2
    end

    local function applySideSheetLayoutToMenuContainer(a1, a2)
        -- Line: 2071
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (val)
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval), getSideSheetDrawerWidth (upval)
        -- upvalues: u797 (upval), NominalSideSheetWidth (upval)
        -- types: a1: Vector2, a2: userdata
        local v1

        if if not FFlagKeepSideSheetOpenBesideMenu then
            FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                and getSideSheetVisibility() and getIsPeoplePageOpen()
        else
            shouldInsetMenuForSideSheet() then
            local v2 = getSideSheetDrawerWidth()
            v1 = if not u797 then v2 else if not (v2 <= 0) then v2 else NominalSideSheetWidth
        else
            v1 = 0
        end

        if v1 <= 0 then
            return a1, a2
        end

        return (UDim2.new(a1.X.Scale, a1.X.Offset + v1 / 2, 0.5, 0)), Vector2.new(a2.X, 0.5)
    end

    local function applySharedMenuContainer(a1)
        -- Line: 2091
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (val)
        -- upvalues: getBesideSideSheetWindowArea (upval), u0 (val), FFlagSideSheetOpenPeoplePage (upval)
        -- upvalues: getDidSideSheetOpenWithPeoplePage (upval), getSideSheetVisibility (upval)
        -- upvalues: getIsPeoplePageOpen (upval), getSideSheetDrawerWidth (upval), u797 (upval)
        -- upvalues: NominalSideSheetWidth (upval), GuiService (upval)
        local v1, v2, v3
        local v4 = if not FFlagKeepSideSheetOpenBesideMenu or not shouldInsetMenuForSideSheet() then
            nil
        else
            getBesideSideSheetWindowArea()

        if v4 ~= nil then
            v1 = u0.ClippingShield.AbsolutePosition
                - GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets).Min
            u0.MenuContainer.AutomaticSize = Enum.AutomaticSize.None

            return (UDim2.fromOffset(v4.position.X - v1.X, v4.position.Y - v1.Y)), Vector2.zero,
                UDim2.fromOffset(v4.size.X, v4.size.Y)
        end

        if FFlagKeepSideSheetOpenBesideMenu then
            u0.MenuContainer.AutomaticSize = a1.AutomaticSize
        end

        local Position = a1.Position
        local AnchorPoint = a1.AnchorPoint

        if if not FFlagKeepSideSheetOpenBesideMenu then
            FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                and getSideSheetVisibility() and getIsPeoplePageOpen()
        else
            shouldInsetMenuForSideSheet() then
            local v5 = getSideSheetDrawerWidth()
            v3 = if not u797 then v5 else if not (v5 <= 0) then v5 else NominalSideSheetWidth
        else
            v3 = 0
        end

        if not (v3 <= 0) then
            v1 = UDim2.new(Position.X.Scale, Position.X.Offset + v3 / 2, 0.5, 0)
            v2 = Vector2.new(AnchorPoint.X, 0.5)
        else
            v1 = Position
            v2 = AnchorPoint
        end

        return v1, v2, a1.Size
    end

    local function onScreenSizeChanged(a1)
        -- Line: 2110
        -- upvalues: FFlagClosePeoplePageWhenNoRoomBesideSideSheet (upval), FFlagSideSheetOpenPeoplePage (upval)
        -- upvalues: getDidSideSheetOpenWithPeoplePage (upval), getSideSheetVisibility (upval)
        -- upvalues: getIsPeoplePageOpen (upval), closePeoplePageWhenNoRoomBesideSideSheet (upval), RobloxGui (upval)
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u0 (val), getHasRoomForPeoplePage (upval)
        -- upvalues: doesMenuPageCloseSideSheet (upval), setIsMenuShownBesideSideSheet (upval), toggleSideSheet (upval)
        -- upvalues: logSidesheetClosed (upval), Source (upval), u335 (upval), Utility (upval), Theme (upval)
        -- upvalues: mountMenuButtons (val), InGameMenu (upval), u74 (upval), VRService (upval)
        -- upvalues: applySharedMenuContainer (val), shouldInsetMenuForSideSheet (val), getSideSheetDrawerWidth (upval)
        -- upvalues: u797 (upval), NominalSideSheetWidth (upval), getSideSheetMenuPageWidth (upval)
        -- upvalues: isSideSheetEnabled (upval), getBesideSideSheetWindowArea (upval), RunService (upval)
        -- upvalues: setBottomBarSelection (val), removeBottomBarBindings (val), getSideSheetMenuPageHeight (upval)
        -- types: a1: boolean?
        local Size, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, y

        if FFlagClosePeoplePageWhenNoRoomBesideSideSheet
            and FFlagSideSheetOpenPeoplePage
            and getDidSideSheetOpenWithPeoplePage()
            and getSideSheetVisibility()
            and getIsPeoplePageOpen()
            and closePeoplePageWhenNoRoomBesideSideSheet(RobloxGui.AbsoluteSize.X) then
            return
        end

        if FFlagKeepSideSheetOpenBesideMenu
            and a1
            and getSideSheetVisibility()
            and u0.Visible
            and not getHasRoomForPeoplePage(false, RobloxGui.AbsoluteSize.X) then
            local CurrentPage = u0.Pages.CurrentPage
            local Name = if not CurrentPage then nil else CurrentPage.Page.Name

            if not doesMenuPageCloseSideSheet(Name)
                and (not FFlagSideSheetOpenPeoplePage or not getDidSideSheetOpenWithPeoplePage()
                    or not getSideSheetVisibility() or not getIsPeoplePageOpen()) then
                setIsMenuShownBesideSideSheet(false)
                toggleSideSheet(false)
                logSidesheetClosed(Source.NoRoom)

                return
            end
        end

        local function getBackBarVisible() -- Line: 2140; upvalues: u335 (upval), u0 (upval)
            if u335.FFlagMoveTraversalButtonToSideSheet and not u0.BackBarRef then
                return false
            end

            if not u0.BackBarRef:getValue() then
                return false
            end

            return u0.BackBarRef:getValue().Visible
        end

        local function getFrontBarVisible() -- Line: 2147; upvalues: u0 (upval)
            if not u0.FrontBarRef:getValue() then
                return false
            end

            return u0.FrontBarRef:getValue().Visible
        end

        if u0.Visible then
            if Utility:IsPortrait() then
                if not Theme.AlwaysShowBottomBar() then
                    if u0.BottomButtonFrameRoot and u0.BottomButtonFrameRoot then
                        u0.BottomButtonFrameRoot:unmount()

                        u0.BottomButtonFrameRoot = nil
                    end

                    if u0.PlayersPage then
                        u0.PlayersPage:CreateMenuButtonsContainer()
                    end
                else
                    if not u0.BottomButtonFrameRoot then
                        mountMenuButtons()
                    end

                    if u0.PlayersPage then
                        u0.PlayersPage:UnmountMenuButtonsContainer()
                    end
                end
            elseif not Utility:IsSmallTouchScreen() then
                if not u0.BottomButtonFrameRoot then
                    mountMenuButtons()
                end

                if u0.PlayersPage then
                    u0.PlayersPage:UnmountMenuButtonsContainer()
                end
            elseif not Theme.AlwaysShowBottomBar() then
                if u0.BottomButtonFrameRoot and u0.BottomButtonFrameRoot then
                    u0.BottomButtonFrameRoot:unmount()

                    u0.BottomButtonFrameRoot = nil
                end

                if u0.PlayersPage then
                    u0.PlayersPage:CreateMenuButtonsContainer()
                end
            else
                if not u0.BottomButtonFrameRoot then
                    mountMenuButtons()
                end

                if u0.PlayersPage then
                    u0.PlayersPage:UnmountMenuButtonsContainer()
                end
            end
        end

        local v11 = Theme.MenuContainerPosition(u0.SettingsUIDelegate)
        local PageMaxHeight = InGameMenu.PageMaxHeight
        local v12 = 0.050000000000000044
            * (if not u335.isInExperienceUIVREnabled then
                RobloxGui.AbsoluteSize.y
            else
                u0.SettingsUIDelegate:getFullScreenSize())
        local v13 = Utility:IsPortrait()

        if u74 then
            PageMaxHeight = 800
            v12 = 0.07 * y
        elseif Utility:IsSmallTouchScreen() then
            v12 = math.min(10, 0.010000000000000009 * y)
        elseif u335.isInExperienceUIVREnabled and VRService.VREnabled then
            v12 = 0
        end

        if not FFlagKeepSideSheetOpenBesideMenu then
            local Position = v11.Position
            local AnchorPoint = v11.AnchorPoint

            if if not FFlagKeepSideSheetOpenBesideMenu then
                FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                    and getSideSheetVisibility() and getIsPeoplePageOpen()
            else
                shouldInsetMenuForSideSheet() then
                v4 = getSideSheetDrawerWidth()
                v3 = if not u797 then v4 else if not (v4 <= 0) then v4 else NominalSideSheetWidth
            else
                v3 = 0
            end

            if not (v3 <= 0) then
                v1 = UDim2.new(Position.X.Scale, Position.X.Offset + v3 / 2, 0.5, 0)
                v2 = Vector2.new(AnchorPoint.X, 0.5)
            else
                v1 = Position
                v2 = AnchorPoint
            end

            v9 = v1
            v10 = v2
            Size = v11.Size
        else
            local v14
            v1, v2, v14 = applySharedMenuContainer(v11)
            v9 = v1
            v10 = v2
            Size = v14
        end

        u0.MenuContainer.Size = Size
        u0.MenuContainer.Position = v9
        u0.MenuContainer.AnchorPoint = v10
        local Offset = u0.HubBar.Size.Y.Offset
        v2 = v12 * 2 + Offset * 2
        local Offset_2 = 0

        if not u335.FFlagAddTraversalBackButton then
            if (if not u335.FFlagMoveTraversalButtonToSideSheet then
                    if u0.BackBarRef:getValue() then u0.BackBarRef:getValue().Visible else false
                else
                    if not u0.BackBarRef then
                        false
                    else
                        if u0.BackBarRef:getValue() then
                            u0.BackBarRef:getValue().Visible
                        else
                            false)
                and u0.BackBarRef:getValue() then
                Offset_2 = u0.BackBarRef:getValue().Size.Y.Offset
            end

            if u335.EngineFeatureTeleportHistoryButtons
                and (if u0.FrontBarRef:getValue() then u0.FrontBarRef:getValue().Visible else false)
                and u0.FrontBarRef:getValue() then
                Offset_2 = Offset_2 + u0.FrontBarRef:getValue().Size.Y.Offset
            end
        end

        if v13 then
            u0.HubBar.Position = UDim2.new(0.5, 0, 0, 10)
            local HubBar_2 = u0.HubBar
            local new_2 = UDim2.new
            v5 = RobloxGui.AbsoluteSize.X - 40
            v7 = if not FFlagKeepSideSheetOpenBesideMenu then
                FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                    and getSideSheetVisibility() and getIsPeoplePageOpen()
            else
                shouldInsetMenuForSideSheet()

            if v7 then
                v8 = getSideSheetDrawerWidth()
                v6 = if not u797 then v8 else if not (v8 <= 0) then v8 else NominalSideSheetWidth
            else
                v6 = 0
            end

            if not (v6 <= 0) then
                v7 = Theme.HubPadding()
                v4 = math.max(150, (math.min(v5, (getSideSheetMenuPageWidth(RobloxGui.AbsoluteSize.X, v6, v7.PaddingLeft.Offset + v7.PaddingRight.Offset)))))
            else
                v4 = v5
            end

            HubBar_2.Size = new_2(0, v4, 0, 54)
        elseif u74 then
            u0.HubBar.Size = UDim2.new(0, 1200, 0, 100)
        elseif Utility:IsSmallTouchScreen() then
            local HubBar_3 = u0.HubBar
            local new_3 = UDim2.new
            v5 = RobloxGui.AbsoluteSize.X - 60
            v7 = if not FFlagKeepSideSheetOpenBesideMenu then
                FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                    and getSideSheetVisibility() and getIsPeoplePageOpen()
            else
                shouldInsetMenuForSideSheet()

            if v7 then
                v8 = getSideSheetDrawerWidth()
                v6 = if not u797 then v8 else if not (v8 <= 0) then v8 else NominalSideSheetWidth
            else
                v6 = 0
            end

            if not (v6 <= 0) then
                v7 = Theme.HubPadding()
                v4 = math.max(150, (math.min(v5, (getSideSheetMenuPageWidth(RobloxGui.AbsoluteSize.X, v6, v7.PaddingLeft.Offset + v7.PaddingRight.Offset)))))
            else
                v4 = v5
            end

            HubBar_3.Size = new_3(0, v4, 0, 52)
        elseif not u335.isInExperienceUIVREnabled then
            local HubBar_5 = u0.HubBar
            local new_5 = UDim2.new
            local HubBarWidth = InGameMenu.HubBarWidth
            v7 = if not FFlagKeepSideSheetOpenBesideMenu then
                FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                    and getSideSheetVisibility() and getIsPeoplePageOpen()
            else
                shouldInsetMenuForSideSheet()

            if v7 then
                v8 = getSideSheetDrawerWidth()
                v6 = if not u797 then v8 else if not (v8 <= 0) then v8 else NominalSideSheetWidth
            else
                v6 = 0
            end

            if not (v6 <= 0) then
                v7 = Theme.HubPadding()
                v4 = math.max(150, (math.min(HubBarWidth, (getSideSheetMenuPageWidth(RobloxGui.AbsoluteSize.X, v6, v7.PaddingLeft.Offset + v7.PaddingRight.Offset)))))
            else
                v4 = HubBarWidth
            end

            HubBar_5.Size = new_5(0, v4, 0, InGameMenu.HubBarHeight)
        else
            local HubBar_4 = u0.HubBar
            local new_4 = UDim2.new
            v5 = u0.SettingsUIDelegate:getHubBarSize()
            v7 = if not FFlagKeepSideSheetOpenBesideMenu then
                FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                    and getSideSheetVisibility() and getIsPeoplePageOpen()
            else
                shouldInsetMenuForSideSheet()

            if v7 then
                v8 = getSideSheetDrawerWidth()
                v6 = if not u797 then v8 else if not (v8 <= 0) then v8 else NominalSideSheetWidth
            else
                v6 = 0
            end

            if not (v6 <= 0) then
                v7 = Theme.HubPadding()
                v4 = math.max(150, (math.min(v5, (getSideSheetMenuPageWidth(RobloxGui.AbsoluteSize.X, v6, v7.PaddingLeft.Offset + v7.PaddingRight.Offset)))))
            else
                v4 = v5
            end

            HubBar_4.Size = new_4(0, v4, 0, 60)
        end

        local Offset_3 = if isSideSheetEnabled then
            u0.HubBar.Size.Y.Offset
        else
            if Theme.AlwaysShowBottomBar() then
                u0.HubBar.Size.Y.Offset
                    + u0.BottomButtonFrame.Size.Y.Offset
            else
                u0.HubBar.Size.Y.Offset
        local v15 = v12 * 2
        v2 = v15
            + (if not u335.FFlagFixDisableTopPaddingError then
                if not u0.Pages.CurrentPage.DisableTopPadding then Offset_3 else 0
            else
                if u0.Pages.CurrentPage == nil then
                    Offset_3
                else
                    if not u0.Pages.CurrentPage.DisableTopPadding then Offset_3 else 0)

        if not u335.FFlagAddTraversalBackButton then
            Offset_2 = if not (if not u335.FFlagMoveTraversalButtonToSideSheet then
                if u0.BackBarRef:getValue() then u0.BackBarRef:getValue().Visible else false
            else
                if not u0.BackBarRef then
                    false
                else
                    if u0.BackBarRef:getValue() then u0.BackBarRef:getValue().Visible else false) then
                0
            else
                if not u0.BackBarRef:getValue() then
                    0
                else
                    u0.BackBarRef:getValue().Size.Y.Offset

            if u335.EngineFeatureTeleportHistoryButtons
                and (if u0.FrontBarRef:getValue() then u0.FrontBarRef:getValue().Visible else false)
                and u0.FrontBarRef:getValue() then
                Offset_2 = Offset_2 + u0.FrontBarRef:getValue().Size.Y.Offset
            end
        end

        v15 = if not FFlagKeepSideSheetOpenBesideMenu then
            nil
        else
            if not shouldInsetMenuForSideSheet() then nil else getBesideSideSheetWindowArea()

        if v15 then
            local MenuContainerPadding = u0.MenuContainerPadding
            u0.HubBar.Size = UDim2.new(0, math.max(0, v15.size.X - MenuContainerPadding.PaddingLeft.Offset - MenuContainerPadding.PaddingRight.Offset), 0, u0.HubBar.Size.Y.Offset)
            Offset_3 = u0.HubBar.Size.Y.Offset
        end

        RunService.Heartbeat:wait()

        local v16 = u0.Pages.CurrentPage

        if Utility:IsPortrait() then
            if Theme.AlwaysShowBottomBar() then
                v3 = false

                if v16 ~= nil then
                    v3 = v16.ShouldShowBottomBar == true
                end
            else
                v3 = false
            end
        elseif not Utility:IsSmallTouchScreen() or Theme.AlwaysShowBottomBar() then
            v3 = false

            if v16 ~= nil then
                v3 = v16.ShouldShowBottomBar == true
            end
        else
            v3 = false
        end

        if not v3 then
            removeBottomBarBindings()
        else
            if u0.Visible then
                if u0.addMenuKeyBindings then
                    u0.addMenuKeyBindings()
                end

                if u0.BottomButtonFrame then
                    u0.BottomButtonFrame.Visible = true
                end
            end

            setBottomBarSelection(u0.Pages.CurrentPage)
        end

        if u335.isInExperienceUIVREnabled then
            v2 = v2 + u0.SettingsUIDelegate:getMenuContainerExtraSpace()
        end

        v3 = y - v2 - Offset_2
        v16 = if not FFlagKeepSideSheetOpenBesideMenu then
            FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                and getSideSheetVisibility() and getIsPeoplePageOpen()
        else
            shouldInsetMenuForSideSheet()

        if v16 then
            v16 = getSideSheetMenuPageHeight
            local Y_2 = u0.Shield.AbsoluteSize.Y
            v8 = Theme.HubPadding()
            v3 = v16(Y_2, Offset_3 + v8.PaddingTop.Offset + v8.PaddingBottom.Offset + Offset_2)
        end

        if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
            v16 = if not FFlagKeepSideSheetOpenBesideMenu then
                FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                    and getSideSheetVisibility() and getIsPeoplePageOpen()
            else
                shouldInsetMenuForSideSheet()
            u0.PageView.VerticalScrollBarInset = if not v16 then
                Enum.ScrollBarInset.ScrollBar
            else
                Enum.ScrollBarInset.Always
        end

        if v13 then
            v16 = v3
        elseif PageMaxHeight < v3 then
            v16 = PageMaxHeight
            u0.HubBar.Position = UDim2.new(u0.HubBar.Position.X.Scale, u0.HubBar.Position.X.Offset, 0.5, -PageMaxHeight / 2 - u0.HubBar.Size.Y.Offset)

            if u0.BottomButtonFrame then
                u0.BottomButtonFrame.Position = UDim2.new(u0.BottomButtonFrame.Position.X.Scale, u0.BottomButtonFrame.Position.X.Offset, 0.5, PageMaxHeight / 2)
            end
        elseif not (v3 < 150) then
            v16 = v3
            u0.HubBar.Position = UDim2.new(u0.HubBar.Position.X.Scale, u0.HubBar.Position.X.Offset, 0, v12)

            if u0.BottomButtonFrame then
                u0.BottomButtonFrame.Position = UDim2.new(u0.BottomButtonFrame.Position.X.Scale, u0.BottomButtonFrame.Position.X.Offset, 1, -(v12 + Offset_3))
            end
        else
            v16 = 150
            u0.HubBar.Position = UDim2.new(u0.HubBar.Position.X.Scale, u0.HubBar.Position.X.Offset, 0.5, -75 - u0.HubBar.Size.Y.Offset)

            if u0.BottomButtonFrame then
                u0.BottomButtonFrame.Position = UDim2.new(u0.BottomButtonFrame.Position.X.Scale, u0.BottomButtonFrame.Position.X.Offset, 0.5, 75)
            end
        end

        if v15 then
            local MenuContainerPadding_2 = u0.MenuContainerPadding
            v16 = math.max(150, v15.size.Y - Offset_3 - MenuContainerPadding_2.PaddingTop.Offset - MenuContainerPadding_2.PaddingBottom.Offset - Offset_2)
        end

        v4 = UDim2.fromOffset(u0.HubBar.AbsoluteSize.X, v16)

        if u0.BottomButtonFrame then
            u0.BottomButtonFrame.Size = UDim2.new(0, u0.HubBar.Size.X.Offset, 0, u0.HubBar.Size.Y.Offset)
        end

        v5 = Theme.HubPadding()
        v6 = v5.PaddingLeft.Offset + v5.PaddingRight.Offset
        v7 = v5.PaddingTop.Offset + v5.PaddingBottom.Offset
        u0.ReactPage.Size = UDim2.new(0, u0.HubBar.AbsoluteSize.X + v6, 0, v16 + Offset_3 + v7)

        if v15 then
            u0.ReactPage.Size = UDim2.fromOffset(v15.size.X, v15.size.Y)
        end

        u0.PageViewClipper.Size = v4

        if not v13 then
            u0.PageViewClipper.Position = UDim2.new(u0.PageViewClipper.Position.X.Scale, u0.PageViewClipper.Position.X.Offset, 0.5, -v16 / 2)
            return
        end

        u0.PageViewClipper.Position = UDim2.new(0.5, 0, 0, u0.HubBar.Position.Y.Offset + u0.HubBar.AbsoluteSize.Y)
    end

    if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
        local function scheduleSideSheetPeoplePageLayoutRefresh()
            -- Line: 2416
            -- upvalues: u0 (val), doesMenuPageCloseSideSheet (upval), getSideSheetVisibility (upval)
            -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
            -- upvalues: getIsPeoplePageOpen (upval), FFlagKeepSideSheetOpenBesideMenu (upval)
            -- upvalues: getIsMenuShownBesideSideSheet (upval), shouldInsetMenuForSideSheet (val)
            -- upvalues: setIsMenuShownBesideSideSheet (upval), onScreenSizeChanged (val)
            local CurrentPage = u0.Pages.CurrentPage
            local Name = if not CurrentPage then nil else CurrentPage.Page.Name

            if not doesMenuPageCloseSideSheet(Name) and not getSideSheetVisibility() then
                if FFlagSideSheetOpenPeoplePage
                    and getDidSideSheetOpenWithPeoplePage()
                    and getIsPeoplePageOpen() then
                    return
                end

                if FFlagKeepSideSheetOpenBesideMenu and getIsMenuShownBesideSideSheet(false) then
                    return
                end
            end

            local Escape = if not (if not FFlagKeepSideSheetOpenBesideMenu then
                FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                    and getSideSheetVisibility() and getIsPeoplePageOpen()
            else
                shouldInsetMenuForSideSheet()) then
                Enum.SelectionBehavior.Stop
            else
                Enum.SelectionBehavior.Escape

            if u0.Modal then
                local Modal = u0.Modal
                local Visible = if not FFlagKeepSideSheetOpenBesideMenu then
                    u0.Visible
                        and not (FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                            and getSideSheetVisibility() and getIsPeoplePageOpen())
                else
                    u0.Visible and not shouldInsetMenuForSideSheet()
                Modal.Visible = Visible
            end

            if FFlagKeepSideSheetOpenBesideMenu then
                setIsMenuShownBesideSideSheet(shouldInsetMenuForSideSheet() and not (FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage() and getSideSheetVisibility() and getIsPeoplePageOpen()))
            end

            if u0.Page then
                u0.Page.SelectionBehaviorLeft = Escape
            end

            if u0.PageViewClipper then
                u0.PageViewClipper.SelectionBehaviorLeft = Escape
            end

            if u0._sideSheetLayoutRefreshScheduled then
                return
            end

            u0._sideSheetLayoutRefreshScheduled = true
            task.defer(function() -- Line: 2457; upvalues: u0 (upval), onScreenSizeChanged (upval)
                u0._sideSheetLayoutRefreshScheduled = false

                if u0.Visible and u0.MenuContainer then
                    onScreenSizeChanged()
                end
            end)
        end

        u0._scheduleSideSheetLayoutRefresh = scheduleSideSheetPeoplePageLayoutRefresh
        u0._sideSheetLayoutEffectDispose = Signals.createEffect(function(a1)
            -- Line: 2466
            -- upvalues: getSideSheetVisibility (upval), getSideSheetDrawerWidth (upval), getIsPeoplePageOpen (upval)
            -- upvalues: getDidSideSheetOpenWithPeoplePage (upval), scheduleSideSheetPeoplePageLayoutRefresh (val)
            getSideSheetVisibility(a1)
            getSideSheetDrawerWidth(a1)
            getIsPeoplePageOpen(a1)
            getDidSideSheetOpenWithPeoplePage(a1)
            scheduleSideSheetPeoplePageLayoutRefresh()
        end)
    end

    local function onPreferredTransparencyChanged()
        -- Line: 2475
        -- upvalues: u0 (val), Theme (upval), GuiService (upval)
        u0.MenuContainer.BackgroundTransparency = (Theme.transparency("MenuContainer", 1))
            * GuiService.PreferredTransparency
    end

    local function toggleQuickProfilerFromHotkey(a1, a2, a3)
        -- Line: 2479
        -- upvalues: UserInputService (upval), GameSettings (upval)
        if not UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
            and not UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
            return
        end

        if a1 == "Show Quick Profiler" and a2 and a2 == Enum.UserInputState.Begin then
            GameSettings.PerformanceStatsVisible = not GameSettings.PerformanceStatsVisible
        end
    end

    local function toggleDevConsole(a1, a2, a3) -- Line: 2495; upvalues: DevConsoleMaster (upval)
        if a1 == "Open Dev Console" and a2 and a2 == Enum.UserInputState.Begin then
            DevConsoleMaster:ToggleVisibility()
        end
    end

    local u198 = u72
    local u199 = {
        [Enum.UserInputType.Gamepad1] = true,
        [Enum.UserInputType.Gamepad2] = true,
        [Enum.UserInputType.Gamepad3] = true,
        [Enum.UserInputType.Gamepad4] = true,
        [Enum.KeyCode.Left] = true,
        [Enum.KeyCode.Right] = true,
        [Enum.KeyCode.Up] = true,
        [Enum.KeyCode.Down] = true,
        [Enum.KeyCode.Tab] = true,
        [Enum.UserInputType.Touch] = false,
        [Enum.UserInputType.MouseButton1] = false,
        [Enum.UserInputType.MouseButton2] = false,
    }

    UserInputService.InputBegan:connect(function(a1) -- Line: 2521; upvalues: u199 (val), u198 (ref)
        if a1.UserInputType and u199[a1.UserInputType] ~= nil then
            u198 = u199[a1.UserInputType]
            return
        end

        if a1.KeyCode and u199[a1.KeyCode] then
            u198 = u199[a1.KeyCode]
        end
    end)

    UserInputService.InputChanged:connect(function(a1) -- Line: 2528; upvalues: u198 (ref)
        if a1.KeyCode ~= Enum.KeyCode.Thumbstick1
            and a1.KeyCode ~= Enum.KeyCode.Thumbstick2 then
            if a1.UserInputType == Enum.UserInputType.Touch
                or a1.UserInputType == Enum.UserInputType.MouseMovement then
                u198 = false
            end

            return
        end

        if not (0.25 <= a1.Position.magnitude) then
            return
        end

        u198 = true
    end)

    local GetHeaderPosition = nil

    local function u237(a1, a2) -- Line: 2540; upvalues: u335 (upval), u0 (val), GetHeaderPosition (ref)
        if u335.FFlagInExperienceReportClosingBugfix and not u0.HubBar.Visible then
            return
        end

        local v1 = GetHeaderPosition(u0.Pages.CurrentPage)

        if v1 < 0 then
            return
        end

        local v2 = v1 + a1

        if a2 then
            if #u0.TabHeaders < v2 then
                v2 = 1
            elseif v2 < 1 then
                v2 = #u0.TabHeaders
            end
        end

        local v3 = u0.TabHeaders[v2]

        if v3 then
            for k, v in pairs(u0.Pages.PageTable) do
                if k:GetTabHeader() == v3 then
                    u0:SwitchToPage(k, true, a1)
                    return
                end
            end
        end
    end

    local function u238(a1, a2, a3) -- Line: 2567; upvalues: u237 (val)
        if a2 ~= Enum.UserInputState.Begin then
            return
        end

        local v1 = 0

        if a3.KeyCode == Enum.KeyCode.ButtonR1 then
            v1 = 1
        elseif a3.KeyCode == Enum.KeyCode.ButtonL1 then
            v1 = -1
        end

        u237(v1, true)
    end

    local function u239(a1) -- Line: 2580; upvalues: UserInputService (upval), u237 (val)
        if a1.KeyCode == Enum.KeyCode.Tab then
            u237(if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then -1 else if not UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then 1 else -1, true)
        end
    end

    local function u240(a1, a2, a3) -- Line: 2593; upvalues: u0 (val)
        if a2 ~= Enum.UserInputState.Begin then
            return
        end

        local v1 = 0

        if a3.KeyCode == Enum.KeyCode.PageUp then
            v1 = -100
        elseif a3.KeyCode == Enum.KeyCode.PageDown then
            v1 = 100
        end

        u0:ScrollPixels(v1)
    end

    if u335.isInExperienceUIVREnabled or u335.FFlagEnableSettingsHubUIDelegateRollout then
        u0.SettingsUIDelegate = require(RobloxGui.Modules.Settings.SettingsUIDelegate).new(u0)
    end

    createGui()

    if u733 then
        setupVoiceListeners()
    end

    function GetHeaderPosition(a1) -- Line: 2617; upvalues: u0 (val)
        local TabHeader = a1:GetTabHeader()

        if not TabHeader then
            return -1
        end

        for k, v in pairs(u0.TabHeaders) do
            if v == TabHeader then
                return k
            end
        end

        return -1
    end

    function u273(a1, a2) -- Line: 2631; upvalues: u273 (ref)
        if a2:IsA("GuiObject") then
            a2.ZIndex = a1
            local Children = a2:GetChildren()
            local v1 = #Children

            for i = 1, v1 do
                u273(a1, Children[i])
            end
        end
    end

    local function AddHeader(a1, a2) -- Line: 2641; upvalues: u0 (val), u273 (ref)
        local v1

        if not a1 then
            return
        end

        table.insert(u0.TabHeaders, a1)

        a2.TabPosition = #u0.TabHeaders
        local v2 = 1 / #u0.TabHeaders
        local v3 = #u0.TabHeaders

        for i = 1, v3 do
            v1 = u0.TabHeaders[i]
            v1.Size = UDim2.new(v2, 0, 1, 0)
        end

        u273(3, a1)

        a1.Parent = u0.HubBarContainer
    end

    local function RemoveHeader(a1) -- Line: 2657; upvalues: u0 (val)
        local v1 = nil
        local v2 = #u0.TabHeaders

        for i = 1, v2 do
            if u0.TabHeaders[i] == a1 then
                v1 = i
                table.remove(u0.TabHeaders, i)
                break
            end
        end

        if v1 then
            local v3
            v2 = #u0.TabHeaders

            for j = v1, v2 do
                v3 = u0.TabHeaders[j]
                v3.Position = UDim2.new(v3.Position.X.Scale, v3.Position.X.Offset - a1.AbsoluteSize.X, v3.Position.Y.Scale, v3.Position.Y.Offset)
            end
        end

        a1.Parent = nil
    end

    function u0.AddPage(a1, a2)
        -- Line: 2680
        -- upvalues: u0 (val), AddHeader (val), setBottomBarSelection (val), u335 (upval)
        u0.Pages.PageTable[a2] = true
        AddHeader(a2:GetTabHeader(), a2)

        a2.Page.Position = UDim2.new(a2.TabPosition - 1, 0, 0, 0)
        a2.LastSelectableObjectsUpdated:connect(function()
            -- Line: 2684
            -- upvalues: setBottomBarSelection (upval), a2 (val)
            setBottomBarSelection(a2)
        end)

        if u335.FFlagIEMTabFocusNav then
            if u335.FFlagIEMTabFocusNav then
                local TabHeader_2 = a2:GetTabHeader()

                if TabHeader_2 then
                    for i, j in a2.FirstSelectableObjects do
                        j.NextSelectionUp = TabHeader_2
                        TabHeader_2.NextSelectionDown = j
                    end
                end
            end

            if u335.FFlagIEMTabFocusNav then
                local v1 = nil

                for k, n in u0.TabHeaders, v1 do
                    n.NextSelectionLeft = nil
                    n.NextSelectionRight = nil
                end

                local v2 = #u0.TabHeaders

                if not (v2 < 2) then
                    u0.TabHeaders[1].NextSelectionLeft = u0.TabHeaders[v2]
                    v1 = u0.TabHeaders[v2]
                    v1.NextSelectionRight = u0.TabHeaders[1]
                end
            end

            a2.FirstSelectableObjectsUpdated:connect(function() -- Line: 2690; upvalues: a2 (val), u335 (upval)
                if not u335.FFlagIEMTabFocusNav then
                    return
                end

                local TabHeader = a2:GetTabHeader()

                if not TabHeader then
                    return
                end

                for i, j in a2.FirstSelectableObjects do
                    j.NextSelectionUp = TabHeader
                    TabHeader.NextSelectionDown = j
                end
            end)
        end
    end

    function u0.RemovePage(a1, a2) -- Line: 2696; upvalues: u0 (val), RemoveHeader (val), u335 (upval)
        u0.Pages.PageTable[a2] = nil
        RemoveHeader(a2:GetTabHeader())
        a2.LastSelectableObjectsUpdated:disconnect()

        if u335.FFlagIEMTabFocusNav then
            a2.FirstSelectableObjectsUpdated:disconnect()

            if not u335.FFlagIEMTabFocusNav then
                return
            end

            for i, j in u0.TabHeaders do
                j.NextSelectionLeft = nil
                j.NextSelectionRight = nil
            end

            local v1 = #u0.TabHeaders

            if v1 < 2 then
                return
            end

            u0.TabHeaders[1].NextSelectionLeft = u0.TabHeaders[v1]
            local v2 = u0.TabHeaders[v1]
            v2.NextSelectionRight = u0.TabHeaders[1]
        end
    end

    function u0.HideBar(a1) -- Line: 2706; upvalues: u0 (val), removeBottomBarBindings (val)
        u0.HubBar.Visible = false
        u0.PageViewClipper.Visible = false

        if u0.BottomButtonFrame then
            removeBottomBarBindings()
        end
    end

    function u0.ShowBar(a1)
        -- Line: 2714
        -- upvalues: u0 (val), Utility (upval), Theme (upval), setBottomBarSelection (val)
        u0.HubBar.Visible = true
        u0.PageViewClipper.Visible = true

        if u0.BottomButtonFrame then
            local v1
            local v2 = u0.Pages.CurrentPage

            if Utility:IsPortrait() then
                if Theme.AlwaysShowBottomBar() then
                    v1 = false

                    if v2 ~= nil then
                        v1 = v2.ShouldShowBottomBar == true
                    end
                else
                    v1 = false
                end
            elseif not Utility:IsSmallTouchScreen() or Theme.AlwaysShowBottomBar() then
                v1 = false

                if v2 ~= nil then
                    v1 = v2.ShouldShowBottomBar == true
                end
            else
                v1 = false
            end

            if v1 then
                if u0.Visible then
                    if u0.addMenuKeyBindings then
                        u0.addMenuKeyBindings()
                    end

                    if u0.BottomButtonFrame then
                        u0.BottomButtonFrame.Visible = true
                    end
                end

                setBottomBarSelection(u0.Pages.CurrentPage)
            end
        end
    end

    function u0.ScrollPixels(a1, a2) -- Line: 2723; upvalues: u0 (val)
        local Y = u0.PageView.CanvasPosition.Y
        local v1 = u0.PageView.CanvasSize.Y.Offset
            - u0.PageViewClipper.AbsoluteSize.y
        local v2 = math.max(0, (math.min(Y + a2, v1)))
        u0.PageView.CanvasPosition = Vector2.new(0, v2)
    end

    function u0.ScrollToFrame(a1, a2, a3) -- Line: 2731; upvalues: u198 (ref), u0 (val), Constants (upval)
        if not u198 and not a3 then
            return
        end

        local v1 = a2.AbsolutePosition.y
            - u0.Pages.CurrentPage.Page.AbsolutePosition.y
        local v2 = v1 + a2.AbsoluteSize.y

        if v1 < u0.PageView.CanvasPosition.y then
            u0.PageView.CanvasPosition = Vector2.new(0, v1)
            return
        end

        if u0.Pages.CurrentPage.Page.Name == Constants.PeoplePageKey then
            local v3 = v2 - u0.PageView.CanvasPosition.y

            if u0.PageView.AbsoluteSize.Y - Constants.PeoplePageScrollBuffer < v3 then
                u0.PageView.CanvasPosition = Vector2.new(0, v2 - u0.PageView.AbsoluteSize.Y + Constants.PeoplePageScrollBuffer)
                return
            end
        end

        if u0.PageViewClipper.Size.Y.Offset
            < v2 - u0.PageView.CanvasPosition.y then
            u0.PageView.CanvasPosition = Vector2.new(0, v2 - u0.PageViewClipper.Size.Y.Offset)
        end
    end

    function u0.GetFirstPageWithTabHeader(a1) -- Line: 2746; upvalues: u0 (val)
        local v1 = nil

        for k, v in pairs(u0.Pages.PageTable) do
            if k:GetTabHeader() ~= nil and k.TabPosition == 1 then
                v1 = k
                break
            end
        end

        if v1 ~= nil then
            return v1
        end

        error("No page with tab header found")

        return nil
    end

    function u0.InitInPage(a1, a2)
        -- Line: 2765
        -- upvalues: u0 (val), Utility (upval), Theme (upval), setBottomBarSelection (val), isSideSheetEnabled (upval)
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u111 (ref)
        local PageViewInnerFrame, v1
        local TabPosition = a2.TabPosition

        for k, v in pairs(u0.Pages.PageTable) do
            if k ~= a2 then
                PageViewInnerFrame = u0.PageViewInnerFrame
                k:Hide(-1, TabPosition, true, nil, PageViewInnerFrame)
            end
        end

        if Utility:IsSmallTouchScreen() and u0.BottomButtonFrame then
            local v2 = a2 or u0.Pages.CurrentPage

            if Utility:IsPortrait() then
                if Theme.AlwaysShowBottomBar() then
                    v1 = false

                    if v2 ~= nil then
                        v1 = v2.ShouldShowBottomBar == true
                    end
                else
                    v1 = false
                end
            elseif not Utility:IsSmallTouchScreen() or Theme.AlwaysShowBottomBar() then
                v1 = false

                if v2 ~= nil then
                    v1 = v2.ShouldShowBottomBar == true
                end
            else
                v1 = false
            end

            if not v1 then
                u0.BottomButtonFrame.Visible = false
            else
                if u0.Visible then
                    if u0.addMenuKeyBindings then
                        u0.addMenuKeyBindings()
                    end

                    if u0.BottomButtonFrame then
                        u0.BottomButtonFrame.Visible = true
                    end
                end

                setBottomBarSelection(a2)
            end

            local HubBar = u0.HubBar
            local v3 = a2 or u0.Pages.CurrentPage
            HubBar.Visible = if not isSideSheetEnabled then
                v3.ShouldShowBottomBar == true
            else
                v3.ShouldShowHubBar == true
        end

        v1 = a2.IsPageClipped == true
        u0.PageViewClipper.ClipsDescendants = v1
        u0.PageView.ClipsDescendants = v1
        u0.PageViewInnerFrame.ClipsDescendants = v1
        u0.Pages.CurrentPage = a2
        u0.Pages.CurrentPage.Active = true

        u0.CurrentPageSignal:fire(u0.Pages.CurrentPage and u0.Pages.CurrentPage.Page.Name or nil)

        if FFlagKeepSideSheetOpenBesideMenu and u0._scheduleSideSheetLayoutRefresh then
            u0._scheduleSideSheetLayoutRefresh()
        end

        if isSideSheetEnabled then
            local CurrentPage_3 = u0.Pages.CurrentPage
            local v4 = CurrentPage_3 or u0.Pages.CurrentPage

            if not (if not isSideSheetEnabled then
                v4.ShouldShowBottomBar == true
            else
                v4.ShouldShowHubBar == true) then
                u0.PageTitleLabel.Text = ""
            elseif CurrentPage_3.TabHeader then
                u0.PageTitleLabel.Text = CurrentPage_3.TabHeader.TabLabel.Title.Text
            else
                u0.PageTitleLabel.Text = ""
            end
        end

        local Size = u0.Pages.CurrentPage:GetSize()
        u0.PageView.CanvasSize = UDim2.new(0, 0, 0, Size.Y)
        u111 = u0.Pages.CurrentPage.Page.Changed:connect(function(a1) -- Line: 2809; upvalues: u0 (upval)
            if a1 == "AbsoluteSize" then
                local Size = u0.Pages.CurrentPage:GetSize()
                u0.PageView.CanvasSize = UDim2.new(0, 0, 0, Size.Y)
            end
        end)
    end

    function u0.SwitchToPage(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 2817
        -- upvalues: u0 (val), u335 (upval), u739 (upval), Utility (upval), Theme (upval), isSideSheetEnabled (upval)
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), applySharedMenuContainer (val)
        -- upvalues: shouldInsetMenuForSideSheet (val), FFlagSideSheetOpenPeoplePage (upval)
        -- upvalues: getDidSideSheetOpenWithPeoplePage (upval), getSideSheetVisibility (upval)
        -- upvalues: getIsPeoplePageOpen (upval), getSideSheetDrawerWidth (upval), u797 (upval)
        -- upvalues: NominalSideSheetWidth (upval), u111 (ref), u112 (ref), setBottomBarSelection (val)
        -- upvalues: onScreenSizeChanged (val), Cryo (upval), IXPServiceWrapper (upval), RbxAnalyticsService (upval)
        -- upvalues: Constants (upval), Flags (upval), ExperienceMenuSessionManagerInstance (upval)
        -- upvalues: ReactPageSignal (upval)
        local PageViewInnerFrame_2, Size, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10

        if u0.Pages.PageTable[a2] == nil then
            return
        end

        if u335.FFlagPreventHiddenSwitchPage and u0:GetVisibility() == false then
            return
        end

        if u739 then
            if a2.Page.Name ~= "ReportAbuseMenuNewContainerPage" then
                u0.PageViewInnerFrame.UIPadding.PaddingTop = UDim.new(0, 5)
            else
                u0.PageViewInnerFrame.UIPadding.PaddingTop = UDim.new(0, 0)
            end
        end

        local v11 = UDim.new(0, 0)
        local v12 = UDim.new(0, 0)
        local v13 = Utility:IsPortrait() or Utility:IsSmallTouchScreen()
        local v14 = not v13 or Theme.AlwaysShowBottomBar()

        if not Utility:IsSmallTouchScreen() then
            v14 = true
        end

        if u0.HubBar then
            v1 = a2 or u0.Pages.CurrentPage

            if not (if not isSideSheetEnabled then
                    v1.ShouldShowBottomBar == true
                else
                    v1.ShouldShowHubBar == true)
                and not a2.DisableTopPadding then
                v11 = UDim.new(0, u0.HubBar.AbsoluteSize.Y)
            end
        end

        if not isSideSheetEnabled and u0.BottomButtonFrame and v14 then
            v1 = a2 or u0.Pages.CurrentPage

            if Utility:IsPortrait() then
                if Theme.AlwaysShowBottomBar() then
                    v13 = false

                    if v1 ~= nil then
                        v13 = v1.ShouldShowBottomBar == true
                    end
                else
                    v13 = false
                end
            elseif not Utility:IsSmallTouchScreen() or Theme.AlwaysShowBottomBar() then
                v13 = false

                if v1 ~= nil then
                    v13 = v1.ShouldShowBottomBar == true
                end
            else
                v13 = false
            end

            if not v13 then
                v12 = UDim.new(0, u0.BottomButtonFrame.AbsoluteSize.Y)
            end
        end

        v13 = Theme.HubPadding()
        u0.MenuContainerPadding.PaddingLeft = v13.PaddingLeft
        u0.MenuContainerPadding.PaddingRight = v13.PaddingRight
        u0.MenuContainerPadding.PaddingBottom = v13.PaddingBottom + v12
        u0.MenuContainerPadding.PaddingTop = v13.PaddingTop + v11
        v1 = Theme.MenuContainerPosition(u0.SettingsUIDelegate)

        if not FFlagKeepSideSheetOpenBesideMenu then
            local Position = v1.Position
            local AnchorPoint = v1.AnchorPoint

            if if not FFlagKeepSideSheetOpenBesideMenu then
                FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                    and getSideSheetVisibility() and getIsPeoplePageOpen()
            else
                shouldInsetMenuForSideSheet() then
                local v15 = getSideSheetDrawerWidth()
                v8 = if not u797 then v15 else if not (v15 <= 0) then v15 else NominalSideSheetWidth
            else
                v8 = 0
            end

            if not (v8 <= 0) then
                v4 = UDim2.new(Position.X.Scale, Position.X.Offset + v8 / 2, 0.5, 0)
                v5 = Vector2.new(AnchorPoint.X, 0.5)
            else
                v4 = Position
                v5 = AnchorPoint
            end

            v2 = v4
            v3 = v5
            Size = v1.Size
        else
            v4, v5, v6 = applySharedMenuContainer(v1)
            v2 = v4
            v3 = v5
            Size = v6
        end

        u0.MenuContainer.Position = v2
        u0.MenuContainer.Size = Size
        u0.MenuContainer.AnchorPoint = v3
        local v16 = if a4 ~= nil
            or not u0.Pages.CurrentPage
                or not u0.Pages.CurrentPage.TabHeader or not a2 or not a2.TabHeader then
            a4
        else
            if not (u0.Pages.CurrentPage.TabHeader.AbsolutePosition.x
                < a2.TabHeader.AbsolutePosition.x) then
                -1
            else
                1

        if v16 == nil then
            v16 = 1
        end

        local v17 = if not FFlagKeepSideSheetOpenBesideMenu then
            a5
        else
            if not isSideSheetEnabled then
                a5
            else
                if not shouldInsetMenuForSideSheet() then a5 else true

        if u0.Pages.CurrentPage and u111 ~= nil then
            u111:disconnect()

            u0.Pages.CurrentPage.Active = false
        end

        if u335.FFlagFixDisabledScrollOnIos and u112 ~= nil then
            u112:Disconnect()

            u112 = nil
        end

        local TabPosition = a2.TabPosition
        local v18, v19, v20 = a2, a3, a7

        for k, v in pairs(u0.Pages.PageTable) do
            if k ~= v18 then
                v9 = -v16
                PageViewInnerFrame_2 = u0.PageViewInnerFrame
                v10 = k == u0.Pages.CurrentPage

                k:Hide(v9, TabPosition, v17, nil, PageViewInnerFrame_2, v10)
            end
        end

        if u0.BottomButtonFrame then
            v6 = v18 or u0.Pages.CurrentPage

            if Utility:IsPortrait() then
                if Theme.AlwaysShowBottomBar() then
                    v5 = false

                    if v6 ~= nil then
                        v5 = v6.ShouldShowBottomBar == true
                    end
                else
                    v5 = false
                end
            elseif not Utility:IsSmallTouchScreen() or Theme.AlwaysShowBottomBar() then
                v5 = false

                if v6 ~= nil then
                    v5 = v6.ShouldShowBottomBar == true
                end
            else
                v5 = false
            end

            if not v5 then
                u0.BottomButtonFrame.Visible = false
            else
                if u0.Visible then
                    if u0.addMenuKeyBindings then
                        u0.addMenuKeyBindings()
                    end

                    if u0.BottomButtonFrame then
                        u0.BottomButtonFrame.Visible = true
                    end
                end

                setBottomBarSelection(v18)
            end

            local HubBar = u0.HubBar
            v7 = v18 or u0.Pages.CurrentPage
            HubBar.Visible = if not isSideSheetEnabled then
                v7.ShouldShowBottomBar == true
            else
                v7.ShouldShowHubBar == true
        end

        if u335.FFlagIEMTabFocusNav and u335.FFlagIEMTabFocusNav then
            local TabHeader = v18:GetTabHeader()

            if TabHeader then
                for i, j in v18.FirstSelectableObjects do
                    j.NextSelectionUp = TabHeader
                    TabHeader.NextSelectionDown = j
                end
            end
        end

        v5 = v18.IsPageClipped == true
        u0.PageViewClipper.ClipsDescendants = v5
        u0.PageView.ClipsDescendants = v5
        u0.PageViewInnerFrame.ClipsDescendants = v5
        u0.Pages.CurrentPage = v18

        u0.Pages.CurrentPage:Display(u0.PageViewInnerFrame, v17)

        u0.Pages.CurrentPage.Active = true
        u0.CurrentPageSignal:fire(u0.Pages.CurrentPage and u0.Pages.CurrentPage.Page.Name or nil)

        if FFlagKeepSideSheetOpenBesideMenu and u0._scheduleSideSheetLayoutRefresh then
            u0._scheduleSideSheetLayoutRefresh()
        end

        if isSideSheetEnabled then
            local CurrentPage_6 = u0.Pages.CurrentPage
            v8 = CurrentPage_6 or u0.Pages.CurrentPage

            if not (if not isSideSheetEnabled then
                v8.ShouldShowBottomBar == true
            else
                v8.ShouldShowHubBar == true) then
                u0.PageTitleLabel.Text = ""
            elseif CurrentPage_6.TabHeader then
                u0.PageTitleLabel.Text = CurrentPage_6.TabHeader.TabLabel.Title.Text
            else
                u0.PageTitleLabel.Text = ""
            end
        end

        v7 = u0.Pages.CurrentPage
        v6 = false

        if v7 ~= nil then
            v6 = v7.ShouldDisableDefaultScroll == true
        end

        if not v6 then
            u0.PageView.ScrollBarThickness = Theme.DefaultScrollBarThickness
            u0.PageView.ScrollingEnabled = true
            local Size_2 = u0.Pages.CurrentPage:GetSize()
            u0.PageView.CanvasSize = UDim2.new(0, 0, 0, Size_2.Y)
        else
            u0.PageView.ScrollBarThickness = 0
            u0.PageView.ScrollingEnabled = false
            u0.PageView.CanvasPosition = Vector2.new(0, 0)
            u0.PageView.CanvasSize = UDim2.new(1, 0, 1, 0)

            if u335.FFlagFixDisabledScrollOnIos then
                u112 = (u0.PageView:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                    -- Line: 2945
                    -- upvalues: u0 (upval)
                    if 0 < u0.PageView.CanvasPosition.Magnitude then
                        u0.PageView.CanvasPosition = Vector2.new(0, 0)
                    end
                end)
            end
        end

        u111 = u0.Pages.CurrentPage.Page.Changed:connect(function(a1) -- Line: 2958; upvalues: u0 (upval)
            if a1 == "AbsoluteSize" then
                local v1 = u0.Pages.CurrentPage
                local v2 = false

                if v1 ~= nil then
                    v2 = v1.ShouldDisableDefaultScroll == true
                end

                if not v2 then
                    local Size = u0.Pages.CurrentPage:GetSize()
                    u0.PageView.CanvasSize = UDim2.new(0, 0, 0, Size.Y)
                end
            end
        end)

        if u0.MenuStack[#u0.MenuStack] ~= u0.Pages.CurrentPage and not v19 then
            local MenuStack = u0.MenuStack
            v7 = #u0.MenuStack + 1
            MenuStack[v7] = u0.Pages.CurrentPage
        end

        if v18.DisableTopPadding then
            onScreenSizeChanged()
        end

        v6 = {universeid = tostring(game.GameId)}

        if u335.GetFFlagReportAbuseMenuEntrypointAnalytics() and v20 then
            v6 = Cryo.Dictionary.join(v6, v20)
        end

        if u335.FFlagRespawnChromeShortcutTelemetry and v6.used_shortcut == nil then
            v6.used_shortcut = false
        end

        if v6.playsessionid == nil then
            v6.playsessionid = u0.playSessionId
        end

        if not v18 then
            RbxAnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, "open_unknown_tab", Constants.AnalyticsMenuActionName, v6)
            ExperienceMenuSessionManagerInstance:CloseOpenedMenuTab()
        else
            if u335.FFlagHelpPageIXPExposure
                and u0.HelpPage == v18
                and not u0.HelpPageIXPFetched then
                IXPServiceWrapper:LogUserLayerExposure(u335.FStringHelpPageIXPLayer)

                u0.HelpPageIXPFetched = true
            end

            if u0.GameSettingsPage ~= v18 then
                RbxAnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, "open_" .. v18.Page.Name .. "_tab", Constants.AnalyticsMenuActionName, v6)
            else
                RbxAnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, "open_GameSettings_tab", Constants.AnalyticsMenuActionName, v6)

                if Flags.FFlagIEMSettingsLogExposureIXPFlags and not u0.GameSettingsPageReorderIXPFetched then
                    IXPServiceWrapper:LogFlagLinkedUserLayerExposure((u335.GetFStringInExperienceMenuIXPLayer()))

                    u0.GameSettingsPageReorderIXPFetched = true
                end
            end

            ExperienceMenuSessionManagerInstance:MenuSwitchToPage(v18.Page)
        end

        if u335.FFlagAddTraversalHistory and u335.FFlagIntegrateTraversalHistoryInSideSheet then
            ReactPageSignal(false).setCurrentReactPage(nil)
        end
    end

    function u0.SetActive(a1, a2) -- Line: 3016; upvalues: u0 (val)
        u0.Active = a2

        if u0.Pages.CurrentPage then
            u0.Pages.CurrentPage.Active = a2
        end
    end

    function clearMenuStack() -- Line: 3024; upvalues: u0 (val)
        while u0.MenuStack do
            if not (#u0.MenuStack > 0) then
                break
            end

            u0:PopMenu()
        end
    end

    function setOverrideMouseIconBehavior()
        -- Line: 3030
        -- upvalues: u0 (val), UserInputService (upval), VRService (upval), MouseIconOverrideService (upval)
        -- upvalues: SettingsHubCursorOverride (upval)
        if not u0.Visible then
            return
        end

        if (UserInputService:GetLastInputType()) ~= Enum.UserInputType.Gamepad1
            and not VRService.VREnabled then
            MouseIconOverrideService.push(SettingsHubCursorOverride, Enum.OverrideMouseIconBehavior.ForceShow)
            return
        end

        MouseIconOverrideService.push(SettingsHubCursorOverride, Enum.OverrideMouseIconBehavior.ForceHide)
    end

    function checkLeaveGameUpsell()
        -- Line: 3042
        -- upvalues: u335 (upval), u0 (val), Constants_2 (upval), default (upval), u317 (upval)
        if not u335.GetFFlagEnableLeaveGameUpsellEntrypoint() then
            return
        end

        if not u0.sessionStartTime then
            u0.sessionStartTime = os.time()
        end

        if not u0.sessionStartTime then
            return
        end

        if not u0.checkedUpsell
            and u0.leaveGameUpsellProp == Constants_2.PHONE_UPSELL_VALUE_PROP.None then
            u0.checkedUpsell = true
            u0.leaveGameUpsellProp = default:FetchPhoneVerificationUpsell(Constants_2.EXIT_CONFIRMATION_PHONE_UPSELL_IXP_LAYER, u0.sessionStartTime, true)

            u0.LeaveGameUpsellPage:SetUpsellProp(u0.leaveGameUpsellProp)

            task.delay(
                u317,
                function() -- Line: 3063; upvalues: u0 (upval)
                    u0.checkedUpsell = false
                end
            )

            return
        end

        if u0.checkedUpsell then
            local v1 = default:FetchPhoneVerificationUpsell(Constants_2.EXIT_CONFIRMATION_PHONE_UPSELL_IXP_LAYER, u0.sessionStartTime, false)

            if u0.leaveGameUpsellProp ~= v1 then
                u0.leaveGameUpsellProp = v1
                u0.LeaveGameUpsellPage:SetUpsellProp(u0.leaveGameUpsellProp)
            end
        end
    end

    local function getDarkenBackgroundGoalTransparency()
        -- Line: 3076
        -- upvalues: u335 (upval), u0 (val), Theme (upval)
        if u335.isInExperienceUIVREnabled then
            return u0.SettingsUIDelegate:getDarkBackgroundTheme().Transparency
        end

        return (Theme.transparency("DarkenBackground"))
    end

    local function fadeDarkenBackgroundWithSideSheet(a1)
        -- Line: 3084
        -- upvalues: u0 (val), TweenService (upval), getSideSheetAnimationDuration (upval), u335 (upval), Theme (upval)
        -- types: a1: boolean
        local DarkenBackground = u0.DarkenBackground

        if not DarkenBackground then
            return
        end

        if u0.DarkenBackgroundTween then
            u0.DarkenBackgroundTween:Cancel()
        end

        u0._isFadingOutSideSheetDarkenBackground = not a1

        if a1 then
            if not DarkenBackground.Visible then
                DarkenBackground.BackgroundTransparency = 1
            end

            DarkenBackground.Visible = true
        end

        local u50 = TweenService:Create(
            DarkenBackground,
            TweenInfo.new(getSideSheetAnimationDuration(), Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
            {
                BackgroundTransparency = if not a1 then
                    1
                else
                    if not u335.isInExperienceUIVREnabled then
                        Theme.transparency("DarkenBackground")
                    else
                        u0.SettingsUIDelegate:getDarkBackgroundTheme().Transparency,
            }
        )
        u0.DarkenBackgroundTween = u50

        u50.Completed:Connect(function(a1_2)
            -- Line: 3107
            -- upvalues: u0 (upval), u50 (val), a1 (val), u335 (upval), DarkenBackground (val)
            if a1_2 == Enum.PlaybackState.Completed and u0.DarkenBackgroundTween == u50 then
                u0.DarkenBackgroundTween = nil
                u0._isFadingOutSideSheetDarkenBackground = false

                if not a1 and u335.FFlagSettingsHubIndependentBackgroundVisibility then
                    DarkenBackground.Visible = false
                end
            end
        end)

        u50:Play()
    end

    local u332 = nil

    if u335.FFlagSettingsHubIndependentBackgroundVisibility then
        function u332(a1, a2, a3)
            -- Line: 3121
            -- upvalues: u0 (val), FFlagKeepSideSheetOpenBesideMenu (upval), InExperienceAppChatModal (upval)
            -- upvalues: Constants (upval), FFlagSideSheetOpenPeoplePage (upval)
            -- upvalues: getDidSideSheetOpenWithPeoplePage (upval), getSideSheetVisibility (upval)
            -- upvalues: getIsPeoplePageOpen (upval), getSideSheetAnimationDuration (upval), u335 (upval), Theme (upval)
            -- upvalues: TweenService (upval)
            local Quart, ShieldCloseAnimationTweenTime, ShieldOpenAnimationTweenTime, Transparency, v1, v2

            if not u0.DarkenBackground then
                return
            end

            if FFlagKeepSideSheetOpenBesideMenu then
                if u0._isDarkenBackgroundHeldForSideSheet then
                    return
                end

                if not a1 and u0._isFadingOutSideSheetDarkenBackground then
                    return
                end

                u0._isFadingOutSideSheetDarkenBackground = false
            end

            if not a1 and u0.DarkenBackground.Visible then
                if not InExperienceAppChatModal:getVisible() and not u0.Visible then
                    Transparency = 1
                    Quart = Enum.EasingStyle.Quart
                    ShieldCloseAnimationTweenTime = if not Constants then
                        0.4
                    else
                        Constants.ShieldCloseAnimationTweenTime
                    v1 = if if a3 == nil then
                        FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                            and getSideSheetVisibility() and getIsPeoplePageOpen()
                    else
                        a3 then
                        getSideSheetAnimationDuration()
                    else
                        ShieldCloseAnimationTweenTime

                    if a1 then
                        Transparency = if not u335.isInExperienceUIVREnabled then
                            Theme.transparency("DarkenBackground")
                        else
                            u0.SettingsUIDelegate:getDarkBackgroundTheme().Transparency
                        Quart = Enum.EasingStyle.Quad
                        ShieldOpenAnimationTweenTime = if not Constants then
                            0.5
                        else
                            Constants.ShieldOpenAnimationTweenTime
                        v1 = if not FFlagSideSheetOpenPeoplePage
                            or not getDidSideSheetOpenWithPeoplePage() then
                            ShieldOpenAnimationTweenTime
                        else
                            if getSideSheetVisibility() then
                                getSideSheetAnimationDuration()
                            else
                                ShieldOpenAnimationTweenTime
                    end

                    if not a2 then
                        v2 = TweenInfo.new(v1, Quart, Enum.EasingDirection.Out)

                        if u0.DarkenBackgroundTween then
                            u0.DarkenBackgroundTween:Cancel()
                        end

                        u0.DarkenBackgroundTween = TweenService:Create(
                            u0.DarkenBackground,
                            v2,
                            {BackgroundTransparency = Transparency}
                        )
                        u0.DarkenBackgroundTween:Play()
                    else
                        if u0.DarkenBackgroundTween then
                            u0.DarkenBackgroundTween:Cancel()

                            u0.DarkenBackgroundTween = nil
                        end

                        u0.DarkenBackground.BackgroundTransparency = Transparency
                    end

                    u0.DarkenBackground.Visible = a1

                    return
                end

                return
            end

            Transparency = 1
            Quart = Enum.EasingStyle.Quart
            ShieldCloseAnimationTweenTime = if not Constants then
                0.4
            else
                Constants.ShieldCloseAnimationTweenTime
            v1 = if if a3 == nil then
                FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                    and getSideSheetVisibility() and getIsPeoplePageOpen()
            else
                a3 then
                getSideSheetAnimationDuration()
            else
                ShieldCloseAnimationTweenTime

            if a1 then
                Transparency = if not u335.isInExperienceUIVREnabled then
                    Theme.transparency("DarkenBackground")
                else
                    u0.SettingsUIDelegate:getDarkBackgroundTheme().Transparency
                Quart = Enum.EasingStyle.Quad
                ShieldOpenAnimationTweenTime = if not Constants then
                    0.5
                else
                    Constants.ShieldOpenAnimationTweenTime
                v1 = if not FFlagSideSheetOpenPeoplePage or not getDidSideSheetOpenWithPeoplePage() then
                    ShieldOpenAnimationTweenTime
                else
                    if getSideSheetVisibility() then
                        getSideSheetAnimationDuration()
                    else
                        ShieldOpenAnimationTweenTime
            end

            if not a2 then
                v2 = TweenInfo.new(v1, Quart, Enum.EasingDirection.Out)

                if u0.DarkenBackgroundTween then
                    u0.DarkenBackgroundTween:Cancel()
                end

                u0.DarkenBackgroundTween = TweenService:Create(
                    u0.DarkenBackground,
                    v2,
                    {BackgroundTransparency = Transparency}
                )
                u0.DarkenBackgroundTween:Play()
            else
                if u0.DarkenBackgroundTween then
                    u0.DarkenBackgroundTween:Cancel()

                    u0.DarkenBackgroundTween = nil
                end

                u0.DarkenBackground.BackgroundTransparency = Transparency
            end

            u0.DarkenBackground.Visible = a1
        end
    end

    function setVisibilityInternal(a1, a2, a3, a4, a5)
        -- Line: 3179
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getSideSheetVisibility (upval), getIsPeoplePageOpen (upval)
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), shouldInsetMenuForSideSheet (val), u0 (val)
        -- upvalues: toggleSideSheet (upval), logSidesheetClosed (upval), Source (upval), u335 (upval)
        -- upvalues: PerfUtils (upval), setIsMenuShownBesideSideSheet (upval), RobloxGui (upval), u332 (ref)
        -- upvalues: onScreenSizeChanged (val), Utility (upval), mountMenuButtons (val), GuiService (upval)
        -- upvalues: Theme (upval), ExperienceMenuSessionManagerInstance (upval), Constants (upval)
        -- upvalues: getSideSheetAnimationDuration (upval), GameSettings (upval), TweenService (upval)
        -- upvalues: ContextActionService (upval), isSideSheetEnabled (upval), u238 (val), u240 (val)
        -- upvalues: setBottomBarSelection (val), UserInputService (upval), u239 (val), u644 (upval), VRService (upval)
        -- upvalues: MouseIconOverrideService (upval), SettingsHubCursorOverride (upval), removeBottomBarBindings (val)
        -- upvalues: ChatSelector (upval), FFlagEnableNewBackpack (upval), Features (upval)
        -- upvalues: InExperienceAppChatModal (upval), u645 (upval), SHIELD_INACTIVE_POSITION (upval)
        -- upvalues: RbxAnalyticsService (upval)
        local v1, v2, v3
        local v4 = FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
            and getSideSheetVisibility() and getIsPeoplePageOpen()
        local v5 = FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet()
        local v6 = false
        local v7 = false

        if FFlagKeepSideSheetOpenBesideMenu then
            v6 = u0._keepSideSheetOpenForMenuReplacement == true
            u0._keepSideSheetOpenForMenuReplacement = false
            v7 = u0._animateCloseWithSideSheet == true
            u0._animateCloseWithSideSheet = false
        end

        local Visible = not a1
            and u0.Visible
                and not v6
                    and not v7
                        and (FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage() or v5)
        local _sideSheetCloseSource = if not FFlagKeepSideSheetOpenBesideMenu then
            nil
        else
            u0._sideSheetCloseSource

        if FFlagKeepSideSheetOpenBesideMenu then
            u0._sideSheetCloseSource = nil
        end

        if Visible then
            v1 = FFlagKeepSideSheetOpenBesideMenu and getSideSheetVisibility()
            toggleSideSheet(false)

            if v1 then
                logSidesheetClosed(if _sideSheetCloseSource == nil then Source.MenuClosed else _sideSheetCloseSource)
            end
        end

        if FFlagKeepSideSheetOpenBesideMenu then
            if Visible or v7 then
                v4 = true
            end
        end

        v1 = if not u335.isInExperienceUIVREnabled then
            a2
        else
            a2 or not u0.SettingsUIDelegate:isOpenCloseAnimationAllowed()
        u0.OpenStateChangedCount = u0.OpenStateChangedCount + 1
        local v8 = a1 ~= u0.Visible
        u0.Visible = a1

        if u335.FFlagEnableInGameMenuDurationLogger and v8 and not a1 then
            PerfUtils.menuClose()
        end

        if u0.ResizedConnection then
            u0.ResizedConnection:disconnect()

            u0.ResizedConnection = nil
        end

        if u0.BackBarVisibleConnection then
            u0.BackBarVisibleConnection:disconnect()

            u0.BackBarVisibleConnection = nil
        end

        if u335.EngineFeatureTeleportHistoryButtons and u0.FrontBarVisibleConnection then
            u0.FrontBarVisibleConnection:disconnect()

            u0.FrontBarVisibleConnection = nil
        end

        if u0.PreferredTransparencyChangedConnection then
            u0.PreferredTransparencyChangedConnection:disconnect()

            u0.PreferredTransparencyChangedConnection = nil
        end

        local Modal = u0.Modal
        local Visible_2 = if FFlagSideSheetOpenPeoplePage then
            if not FFlagKeepSideSheetOpenBesideMenu then
                u0.Visible
                    and not (FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                        and getSideSheetVisibility() and getIsPeoplePageOpen())
            else
                u0.Visible and not shouldInsetMenuForSideSheet()
        else
            if not FFlagKeepSideSheetOpenBesideMenu then
                u0.Visible
            else
                if not FFlagKeepSideSheetOpenBesideMenu then
                    u0.Visible
                        and not (FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                            and getSideSheetVisibility() and getIsPeoplePageOpen())
                else
                    u0.Visible and not shouldInsetMenuForSideSheet()
        Modal.Visible = Visible_2

        if FFlagKeepSideSheetOpenBesideMenu then
            setIsMenuShownBesideSideSheet(shouldInsetMenuForSideSheet() and not (FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage() and getSideSheetVisibility() and getIsPeoplePageOpen()))
        end

        if u0.TabConnection then
            u0.TabConnection:disconnect()

            u0.TabConnection = nil
        end

        local PlayerListManager = require(RobloxGui.Modules.PlayerList.PlayerListManager)

        if u335.FFlagSettingsHubIndependentBackgroundVisibility then
            u332(u0.Visible, v1, v4)
        end

        if not u0.Visible then
            u0.CurrentPageSignal:fire("")

            if u0.BottomButtonFrameRoot then
                u0.BottomButtonFrameRoot:unmount()

                u0.BottomButtonFrameRoot = nil
            end

            if u0.PlayersPage then
                u0.PlayersPage:UnmountMenuButtonsContainer()
            end

            if u335.ChromeEnabled and u335.FFlagEnableConsoleExpControls then
                require(RobloxGui.Modules.Chrome.Service):setShortcutBar(nil)
            end

            if u335.GetFFlagEnableAppChatInExperience() and u645 then
                u645 = false
            end

            if u335.isInExperienceUIVREnabled and u335.InExperienceUIVRIXP:isMovePanelToCenter() then
                PlayerListManager:HideTemp("SettingsMenu", false)

                if not u335.FFlagSpatialUIFixMenuPanelChatExclusive or not VRService.VREnabled then
                    ChatSelector:HideTemp("SettingsMenu", false)
                end
            end

            if not v1 then
                local ShieldCloseAnimationTweenTime = if not Constants then
                    0.4
                else
                    Constants.ShieldCloseAnimationTweenTime
                v2 = if if v4 == nil then
                    FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                        and getSideSheetVisibility() and getIsPeoplePageOpen()
                else
                    v4 then
                    getSideSheetAnimationDuration()
                else
                    ShieldCloseAnimationTweenTime

                local function handleShieldClose()
                    -- Line: 3551
                    -- upvalues: u335 (upval), u0 (upval), GuiService (upval)
                    -- upvalues: ExperienceMenuSessionManagerInstance (upval), PerfUtils (upval)
                    if not u335.FFlagAddTraversalBackButton then
                        u0.SettingsShowSignal:fire(u0.Visible)
                    end

                    if not u0.Visible then
                        GuiService:SetMenuIsOpen(false, "SettingsHub")
                        ExperienceMenuSessionManagerInstance:CloseExperienceMenu()
                    end

                    if u335.FFlagEnableInGameMenuDurationLogger then
                        PerfUtils.menuCloseComplete()
                    end
                end

                if u335.FFlagAddTraversalBackButton then
                    u0.SettingsShowSignal:fire(u0.Visible)
                end

                if not GameSettings.ReducedMotion then
                    if u335.ChromeEnabled and u335.FFlagEnableConsoleExpControls then
                        require(RobloxGui.Modules.Chrome.Service):setShortcutBar(nil)
                    end

                    local In = Enum.EasingDirection.In
                    local Quad = Enum.EasingStyle.Quad

                    if if v4 == nil then
                        FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage()
                            and getSideSheetVisibility() and getIsPeoplePageOpen()
                    else
                        v4 then
                        In = Enum.EasingDirection.Out
                        Quad = Enum.EasingStyle.Quart
                    end

                    local v9 = SHIELD_INACTIVE_POSITION
                    u0.Shield:TweenPositionInternal(
                        v9,
                        In,
                        Quad,
                        v2,
                        true,
                        function() -- Line: 3621; upvalues: u0 (upval), handleShieldClose (val)
                            u0.Shield.Visible = u0.Visible
                            handleShieldClose()
                        end
                    )
                else
                    if u0.ReducedMotionOpenTween then
                        u0.ReducedMotionOpenTween:Cancel()

                        u0.ReducedMotionOpenTween = nil
                    end

                    if u0.ReducedMotionCloseTween then
                        u0.ReducedMotionCloseTween:Cancel()

                        u0.ReducedMotionCloseTween = nil
                    end

                    u0.Shield.Parent = u0.CanvasGroup
                    u0.CanvasGroup.Visible = true
                    v3 = TweenInfo.new(0.25)
                    u0.ReducedMotionCloseTween = TweenService:Create(
                        u0.CanvasGroup,
                        v3,
                        {GroupTransparency = 1}
                    )

                    u0.ReducedMotionCloseTween:Play()

                    u0.ReducedMotionCloseTween.Completed:Connect(function(a1)
                        -- Line: 3587
                        -- upvalues: u0 (upval), SHIELD_INACTIVE_POSITION (upval)
                        if a1 == Enum.PlaybackState.Completed then
                            u0.Shield.Position = SHIELD_INACTIVE_POSITION
                            u0.Shield.Visible = u0.Visible
                            u0.Shield.Parent = u0.ClippingShield
                            u0.ReducedMotionCloseTween = nil
                        end

                        u0.CanvasGroup.Visible = false
                    end)

                    handleShieldClose()
                end

                if not u335.FFlagSettingsHubIndependentBackgroundVisibility and u0.DarkenBackground then
                    v3 = TweenInfo.new(v2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

                    if u0.DarkenBackgroundTween then
                        u0.DarkenBackgroundTween:Cancel()
                    end

                    u0.DarkenBackgroundTween = TweenService:Create(
                        u0.DarkenBackground,
                        v3,
                        {BackgroundTransparency = 1}
                    )
                    u0.DarkenBackgroundTween:Play()
                end
            else
                u0.Shield.Position = SHIELD_INACTIVE_POSITION
                u0.Shield.Visible = u0.Visible

                u0.SettingsShowSignal:fire(u0.Visible)
                GuiService:SetMenuIsOpen(false, "SettingsHub")
                ExperienceMenuSessionManagerInstance:CloseExperienceMenu()

                if u335.FFlagEnableInGameMenuDurationLogger then
                    PerfUtils.menuCloseComplete()
                end

                if not u335.FFlagSettingsHubIndependentBackgroundVisibility and u0.DarkenBackground then
                    if u0.DarkenBackgroundTween then
                        u0.DarkenBackgroundTween:Cancel()

                        u0.DarkenBackgroundTween = nil
                    end

                    u0.DarkenBackground.BackgroundTransparency = 1
                end
            end

            if u644 then
                u644:disconnect()
            end

            if not u335.isInExperienceUIVREnabled
                or not u335.InExperienceUIVRIXP:isMovePanelToCenter() and not VRService.VREnabled then
                PlayerListManager:HideTemp("SettingsMenu", false)
                ChatSelector:HideTemp("SettingsMenu", false)
            end

            if not VRService.VREnabled then
                MouseIconOverrideService.pop(SettingsHubCursorOverride)
            end

            u0:CloseReactPage()
            clearMenuStack()

            if not isSideSheetEnabled then
                ContextActionService:UnbindCoreAction("RbxSettingsHubSwitchTab")
            end

            ContextActionService:UnbindCoreAction("RbxSettingsHubStopCharacter")
            ContextActionService:UnbindCoreAction("RbxSettingsScrollHotkey")

            if u0.removeMenuKeyBindings then
                u0.removeMenuKeyBindings()
            end

            local OpenStateChangedCount = u0.OpenStateChangedCount
            delay(
                0.4,
                function() -- Line: 586; upvalues: u0 (upval), OpenStateChangedCount (val)
                    if u0.OpenStateChangedCount == OpenStateChangedCount and u0.BottomButtonFrame then
                        u0.BottomButtonFrame.Visible = false
                    end
                end
            )

            GuiService.SelectedCoreObject = nil
            u0.GameSettingsPage:CloseSettingsPage()
        else
            local v10
            u0.ResizedConnection = RobloxGui.Changed:connect(function(a1)
                -- Line: 3278
                -- upvalues: onScreenSizeChanged (upval), FFlagKeepSideSheetOpenBesideMenu (upval)
                if a1 == "AbsoluteSize" then
                    onScreenSizeChanged(if not FFlagKeepSideSheetOpenBesideMenu then nil else true)
                end
            end)

            if not Utility:IsSmallTouchScreen() then
                mountMenuButtons()
            elseif u0.PlayersPage then
                u0.PlayersPage:CreateMenuButtonsContainer()
            end

            if not u335.FFlagAddTraversalBackButton then
                if not u335.FFlagMoveTraversalButtonToSideSheet then
                    if u0.BackBarRef:getValue() then
                        u0.BackBarVisibleConnection = (u0.BackBarRef:getValue():GetPropertyChangedSignal("Visible")):connect(function()
                            -- Line: 3295
                            -- upvalues: onScreenSizeChanged (upval)
                            onScreenSizeChanged()
                        end)
                    end
                elseif u0.BackBarRef and u0.BackBarRef:getValue() then
                    u0.BackBarVisibleConnection = (u0.BackBarRef:getValue():GetPropertyChangedSignal("Visible")):connect(function()
                        -- Line: 3295
                        -- upvalues: onScreenSizeChanged (upval)
                        onScreenSizeChanged()
                    end)
                end

                if u335.EngineFeatureTeleportHistoryButtons and u0.FrontBarRef:getValue() then
                    u0.FrontBarVisibleConnection = (u0.FrontBarRef:getValue():GetPropertyChangedSignal("Visible")):connect(function()
                        -- Line: 3300
                        -- upvalues: onScreenSizeChanged (upval)
                        onScreenSizeChanged()
                    end)
                end
            end

            onScreenSizeChanged()

            u0.PreferredTransparencyChangedConnection = (GuiService:GetPropertyChangedSignal("PreferredTransparency")):connect(function()
                -- Line: 3307
                -- upvalues: u0 (upval), Theme (upval), GuiService (upval)
                u0.MenuContainer.BackgroundTransparency = (Theme.transparency("MenuContainer", 1))
                    * GuiService.PreferredTransparency
            end)
            u0.MenuContainer.BackgroundTransparency = (Theme.transparency("MenuContainer", 1))
                * GuiService.PreferredTransparency

            u0.SettingsShowSignal:fire(u0.Visible)
            GuiService:SetMenuIsOpen(true, "SettingsHub")
            ExperienceMenuSessionManagerInstance:OpenExperienceMenu()

            u0.Shield.Visible = u0.Visible
            GuiService:CloseInspectMenu()

            if v1 then
                u0.Shield.Position = UDim2.new(0, 0, 0, 0)

                if not u335.FFlagSettingsHubIndependentBackgroundVisibility and u0.DarkenBackground then
                    if u0.DarkenBackgroundTween then
                        u0.DarkenBackgroundTween:Cancel()

                        u0.DarkenBackgroundTween = nil
                    end

                    u0.DarkenBackground.BackgroundTransparency = Theme.transparency("DarkenBackground")
                end
            elseif u0.Shield:IsDescendantOf(game) then
                local ShieldOpenAnimationTweenTime = if not Constants then
                    0.5
                else
                    Constants.ShieldOpenAnimationTweenTime
                v2 = if not FFlagSideSheetOpenPeoplePage or not getDidSideSheetOpenWithPeoplePage() then
                    ShieldOpenAnimationTweenTime
                else
                    if getSideSheetVisibility() then
                        getSideSheetAnimationDuration()
                    else
                        ShieldOpenAnimationTweenTime

                if not GameSettings.ReducedMotion then
                    u0.Shield:TweenPositionInternal(
                        UDim2.new(0, 0, 0, 0),
                        Enum.EasingDirection.InOut,
                        Enum.EasingStyle.Quart,
                        v2,
                        true,
                        function() -- Line: 3375; upvalues: u335 (upval), PerfUtils (upval)
                            if u335.FFlagEnableInGameMenuDurationLogger then
                                PerfUtils.menuOpenComplete()
                            end
                        end
                    )
                else
                    if u0.ReducedMotionOpenTween then
                        u0.ReducedMotionOpenTween:Cancel()

                        u0.ReducedMotionOpenTween = nil
                    end

                    if u0.ReducedMotionCloseTween then
                        u0.ReducedMotionCloseTween:Cancel()

                        u0.ReducedMotionCloseTween = nil
                    end

                    u0.Shield.Parent = u0.CanvasGroup
                    u0.CanvasGroup.GroupTransparency = 1
                    u0.CanvasGroup.Visible = true
                    u0.Shield.Position = UDim2.new(0, 0, 0, 0)
                    v10 = TweenInfo.new(0.25)
                    u0.ReducedMotionOpenTween = TweenService:Create(
                        u0.CanvasGroup,
                        v10,
                        {GroupTransparency = 0}
                    )

                    u0.ReducedMotionOpenTween:Play()

                    u0.ReducedMotionOpenTween.Completed:Connect(function(a1) -- Line: 3356; upvalues: u0 (upval)
                        if a1 == Enum.PlaybackState.Completed then
                            u0.Shield.Parent = u0.ClippingShield
                            u0.ReducedMotionOpenTween = nil
                        end

                        u0.CanvasGroup.Visible = false
                    end)

                    if u335.FFlagEnableInGameMenuDurationLogger then
                        PerfUtils.menuOpenComplete()
                    end
                end

                if not u335.FFlagSettingsHubIndependentBackgroundVisibility and u0.DarkenBackground then
                    v10 = TweenInfo.new(v2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                    if u0.DarkenBackgroundTween then
                        u0.DarkenBackgroundTween:Cancel()
                    end

                    u0.DarkenBackgroundTween = TweenService:Create(
                        u0.DarkenBackground,
                        v10,
                        {BackgroundTransparency = Theme.transparency("DarkenBackground")}
                    )
                    u0.DarkenBackgroundTween:Play()
                end
            else
                u0.Shield.Position = UDim2.new(0, 0, 0, 0)

                if not u335.FFlagSettingsHubIndependentBackgroundVisibility and u0.DarkenBackground then
                    if u0.DarkenBackgroundTween then
                        u0.DarkenBackgroundTween:Cancel()

                        u0.DarkenBackgroundTween = nil
                    end

                    u0.DarkenBackground.BackgroundTransparency = Theme.transparency("DarkenBackground")
                end
            end

            function v2() -- Line: 3399
            end

            if u335.isInExperienceUIVREnabled then
                function v2(a1, a2, a3) -- Line: 3401; upvalues: u0 (upval)
                    if u0.SettingsUIDelegate:isInputEventNeededBySettings(a1, a2, a3) then
                        return Enum.ContextActionResult.Pass
                    end

                    return nil
                end
            end

            ContextActionService:BindCoreAction("RbxSettingsHubStopCharacter", v2, false, Enum.PlayerActions.CharacterForward, Enum.PlayerActions.CharacterBackward, Enum.PlayerActions.CharacterLeft, Enum.PlayerActions.CharacterRight, Enum.PlayerActions.CharacterJump, Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift, Enum.KeyCode.Tab, Enum.UserInputType.Gamepad1, Enum.UserInputType.Gamepad2, Enum.UserInputType.Gamepad3, Enum.UserInputType.Gamepad4)

            if not isSideSheetEnabled then
                ContextActionService:BindCoreAction("RbxSettingsHubSwitchTab", u238, false, Enum.KeyCode.ButtonR1, Enum.KeyCode.ButtonL1)
            end

            ContextActionService:BindCoreAction("RbxSettingsScrollHotkey", u240, false, Enum.KeyCode.PageUp, Enum.KeyCode.PageDown)

            v3 = u0.Pages.CurrentPage

            if Utility:IsPortrait() then
                if Theme.AlwaysShowBottomBar() then
                    v10 = false

                    if v3 ~= nil then
                        v10 = v3.ShouldShowBottomBar == true
                    end
                else
                    v10 = false
                end
            elseif not Utility:IsSmallTouchScreen() or Theme.AlwaysShowBottomBar() then
                v10 = false

                if v3 ~= nil then
                    v10 = v3.ShouldShowBottomBar == true
                end
            else
                v10 = false
            end

            if v10 then
                if u0.Visible then
                    if u0.addMenuKeyBindings then
                        u0.addMenuKeyBindings()
                    end

                    if u0.BottomButtonFrame then
                        u0.BottomButtonFrame.Visible = true
                    end
                end

                setBottomBarSelection(u0.Pages.CurrentPage)
            end

            if u335.ChromeEnabled and u335.FFlagEnableConsoleExpControls then
                (require(RobloxGui.Modules.Chrome.Service)):setShortcutBar((require(RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants)).TILTMENU_SHORTCUTBAR_ID)
            end

            if not isSideSheetEnabled then
                u0.TabConnection = UserInputService.InputBegan:connect(u239)
            end

            setOverrideMouseIconBehavior()

            u644 = UserInputService.LastInputTypeChanged:connect(setOverrideMouseIconBehavior)

            if UserInputService.MouseEnabled and not VRService.VREnabled then
                MouseIconOverrideService.push(SettingsHubCursorOverride, Enum.OverrideMouseIconBehavior.ForceShow)
            end

            u0:CloseReactPage()

            if not a3 then
                u0:SwitchToPage(u0:GetFirstPageWithTabHeader(), nil, 1, true)
            else
                removeBottomBarBindings()
                u0:SwitchToPage(a3, nil, 1, true)
            end

            if if not u335.isInExperienceUIVREnabled then
                true
            else
                if u335.InExperienceUIVRIXP:isMovePanelToCenter() then
                    true
                else
                    not VRService.VREnabled then
                if not PlayerListManager:GetIsModal() then
                    PlayerListManager:HideTemp("SettingsMenu", true)
                else
                    PlayerListManager:SetVisibility(false)
                end

                if not u335.isInExperienceUIVREnabled
                    or not u335.InExperienceUIVRIXP:isMovePanelToCenter()
                    or not u335.FFlagSpatialUIFixMenuPanelChatExclusive
                    or not VRService.VREnabled then
                    ChatSelector:HideTemp("SettingsMenu", true)
                end

                if not FFlagEnableNewBackpack then
                    local BackpackScript = require(RobloxGui.Modules.BackpackScript)

                    if BackpackScript.IsOpen then
                        BackpackScript:OpenClose()
                    end
                else
                    Features.setVisibility(Features.FeatureName.Backpack, false)
                end
            end

            if u335.GetFFlagEnableAppChatInExperience() and InExperienceAppChatModal:getVisible() then
                u645 = true
                InExperienceAppChatModal.default:setVisible(false)
            end

            if not u335.isInExperienceUIVREnabled then
                if not FFlagEnableNewBackpack then
                    local BackpackScript_2 = require(RobloxGui.Modules.BackpackScript)

                    if BackpackScript_2.IsOpen then
                        BackpackScript_2:OpenClose()
                    end
                else
                    Features.setVisibility(Features.FeatureName.Backpack, false)
                end
            end

            u0.GameSettingsPage:OpenSettingsPage()
        end

        v2 = {
            source = a5,
            playsessionid = u0.playSessionId,
            universeid = tostring(game.GameId),
        }

        if v8 then
            if not a1 then
                RbxAnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, Constants.AnalyticsMenuCloseName, Constants.AnalyticsMenuActionName, v2)
            else
                RbxAnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, Constants.AnalyticsMenuOpenName, Constants.AnalyticsMenuActionName, v2)

                if u335.GetFFlagEnableLeaveGameUpsellEntrypoint() then
                    task.spawn(checkLeaveGameUpsell)
                end
            end
        end
    end

    function u0.SetVisibility(a1, a2, a3, a4, a5, a6) -- Line: 3699; upvalues: u0 (val), setVisibilityInternal (ref)
        if u0.Visible == a2 then
            return
        end

        setVisibilityInternal(a2, a3, a4, a5, a6)
    end

    function u0.SetBackgroundVisibility(a1, a2, a3)
        -- Line: 3705
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u0 (val), u332 (ref)
        local _isFadingOutSideSheetDarkenBackground = FFlagKeepSideSheetOpenBesideMenu
            and a2 and u0._isFadingOutSideSheetDarkenBackground

        if u0.DarkenBackground.Visible == a2 and not _isFadingOutSideSheetDarkenBackground then
            return
        end

        u332(a2, a3)
    end

    function u0.GetVisibility(a1) -- Line: 3717; upvalues: u0 (val)
        return u0.Visible
    end

    function u0.ToggleVisibility(a1, a2, a3) -- Line: 3721; upvalues: setVisibilityInternal (ref), u0 (val)
        setVisibilityInternal(not u0.Visible, nil, nil, a2, a3)
    end

    function u0.ReplaceWithWindowBesideSideSheet(a1) -- Line: 3727; upvalues: u0 (val), setVisibilityInternal (ref)
        u0._keepSideSheetOpenForMenuReplacement = true
        setVisibilityInternal(false, true)
    end

    function u0.CloseForSideSheet(a1) -- Line: 3734; upvalues: u0 (val), setVisibilityInternal (ref)
        u0._animateCloseWithSideSheet = true
        setVisibilityInternal(false)
    end

    if FFlagKeepSideSheetOpenBesideMenu then
        u0._sideSheetDimEffectDispose = Signals.createEffect(function(a1)
            -- Line: 3740
            -- upvalues: getSideSheetVisibility (upval), getHasRoomForPeoplePage (upval), u0 (val)
            -- upvalues: fadeDarkenBackgroundWithSideSheet (val), doesMenuStayOpenAloneOnSideSheetRelease (upval)
            -- upvalues: RobloxGui (upval), InExperienceAppChatModal (upval), getWindowShownBesideSideSheet (upval)
            -- upvalues: IntegrationIds (upval), u335 (upval)
            local v1 = getSideSheetVisibility(a1) and getHasRoomForPeoplePage(a1)

            if not v1 then
                if u0._isDarkenBackgroundHeldForSideSheet then
                    u0._isDarkenBackgroundHeldForSideSheet = false

                    if u0.DarkenBackground and u0.DarkenBackground:IsA("GuiButton") then
                        u0.DarkenBackground.Modal = false
                    end

                    local CurrentPage = u0.Pages.CurrentPage
                    local Name = if not CurrentPage then nil else CurrentPage.Page.Name
                    local v2 = doesMenuStayOpenAloneOnSideSheetRelease(u0.Visible, Name, RobloxGui.AbsoluteSize.X)
                    local v3 = InExperienceAppChatModal:getVisible()
                        and (getWindowShownBesideSideSheet(false)) ~= IntegrationIds.ConnectDropdown

                    if not v2 and not v3 then
                        fadeDarkenBackgroundWithSideSheet(false)
                    end
                end
            elseif not u0._isDarkenBackgroundHeldForSideSheet then
                u0._isDarkenBackgroundHeldForSideSheet = true
                u0._isFadingOutSideSheetDarkenBackground = false

                if u0.DarkenBackground and u0.DarkenBackground:IsA("GuiButton") then
                    u0.DarkenBackground.Modal = true
                end

                fadeDarkenBackgroundWithSideSheet(true)
            end

            if u335.FFlagSideSheetScrimCoversSafeZone and u0._updateSystemScrimVisibility then
                u0._updateSystemScrimVisibility()
            end
        end)
    end

    function u0.AddToMenuStack(a1, a2) -- Line: 3774; upvalues: u0 (val)
        if u0.MenuStack[#u0.MenuStack] ~= a2 then
            u0.MenuStack[#u0.MenuStack + 1] = a2
        end
    end

    function u0.InviteToGame(a1)
        -- Line: 3780
        -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), getWindowShownBesideSideSheet (upval)
        -- upvalues: IntegrationIds (upval), u0 (val), shouldInsetMenuForSideSheet (val)
        -- upvalues: setWindowShownBesideSideSheet (upval), u610 (upval), UserInputService (upval), u606 (upval)
        -- upvalues: setDidSideSheetOpenWithPeoplePage (upval), u335 (upval), GameInviteModalManager (upval)
        -- upvalues: GameInviteConstants (upval), RobloxGui (upval), shouldDismissPairedSideSheetAfterInvite (upval)
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: toggleSideSheet (upval)
        local u8 = FFlagKeepSideSheetOpenBesideMenu

        if u8 then
            u8 = (getWindowShownBesideSideSheet(false)) == IntegrationIds.InviteFriends
        end

        local Visible = FFlagKeepSideSheetOpenBesideMenu
            and not u8 and u0.Visible and shouldInsetMenuForSideSheet()
        local v1 = false

        local function releaseUnpositionableInviteClaim()
            -- Line: 3791
            -- upvalues: u8 (val), setWindowShownBesideSideSheet (upval)
            if u8 then
                setWindowShownBesideSideSheet(nil)
            end
        end

        if not game:GetEngineFeature("PlatformFriendsService") or not u610 then
            if (UserInputService:GetPlatform()) ~= Enum.Platform.XBoxOne then
                if Visible then
                    v1 = true
                    setDidSideSheetOpenWithPeoplePage(false)
                    setWindowShownBesideSideSheet(IntegrationIds.InviteFriends)
                    u0:ReplaceWithWindowBesideSideSheet()
                    u0:SetVisibility(false)
                elseif not u8 then
                    if not u335.FFlagAddInviteFriendsIntegration or u0.Visible then
                        u0:ToggleVisibility()
                    end
                end

                GameInviteModalManager:openModal({trigger = GameInviteConstants.Triggers.GameMenu})

                if u335.FFlagEnableConsoleExpControls and u335.ChromeEnabled then
                    require(RobloxGui.Modules.Chrome.Service):setShortcutBar(nil)
                end
            else
                if FFlagKeepSideSheetOpenBesideMenu and u8 then
                    setWindowShownBesideSideSheet(nil)
                end

                if u606 then
                    u606:PopupGameInviteUI()
                end
            end
        elseif u610:IsInviteFriendsEnabled() then
            if FFlagKeepSideSheetOpenBesideMenu and u8 then
                setWindowShownBesideSideSheet(nil)
            end

            u610:ShowInviteFriendsUI()
        elseif (UserInputService:GetPlatform()) ~= Enum.Platform.XBoxOne then
            if Visible then
                v1 = true
                setDidSideSheetOpenWithPeoplePage(false)
                setWindowShownBesideSideSheet(IntegrationIds.InviteFriends)
                u0:ReplaceWithWindowBesideSideSheet()
                u0:SetVisibility(false)
            elseif not u8 then
                if not u335.FFlagAddInviteFriendsIntegration or u0.Visible then
                    u0:ToggleVisibility()
                end
            end

            GameInviteModalManager:openModal({trigger = GameInviteConstants.Triggers.GameMenu})

            if u335.FFlagEnableConsoleExpControls and u335.ChromeEnabled then
                require(RobloxGui.Modules.Chrome.Service):setShortcutBar(nil)
            end
        else
            if FFlagKeepSideSheetOpenBesideMenu and u8 then
                setWindowShownBesideSideSheet(nil)
            end

            if u606 then
                u606:PopupGameInviteUI()
            end
        end

        if not FFlagKeepSideSheetOpenBesideMenu then
            if FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage() then
                toggleSideSheet(false)
            end

            return
        end

        local v2 = shouldDismissPairedSideSheetAfterInvite

        if not v2(FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage(), u8, v1) then
            return
        end

        toggleSideSheet(false)
    end

    function u0.PopMenu(a1, a2, a3, a4)
        -- Line: 3855
        -- upvalues: u0 (val), BindableEvent (val), u335 (upval), RobloxGui (upval)
        if u0.MenuStack then
            local v1 = #u0.MenuStack

            if v1 > 0 then
                v1 = u0.MenuStack[#u0.MenuStack]

                if type(v1) ~= "table" then
                    BindableEvent:Fire(v1)
                end

                table.remove(u0.MenuStack, #u0.MenuStack)
                u0:SwitchToPage(u0.MenuStack[#u0.MenuStack], true, 1, a3)

                if #u0.MenuStack == 0 then
                    if not u335.FFlagAddUILessMode then
                        u0:SetVisibility(false)
                    else
                        u0:SetVisibility(false, nil, nil, nil, a4)
                    end

                    u0.Pages.CurrentPage:Hide(0, 0, nil, nil, u0.PageViewInnerFrame)

                    return
                end

                if u335.ChromeEnabled and u335.FFlagEnableConsoleExpControls then
                    (require(RobloxGui.Modules.Chrome.Service)):setShortcutBar((require(RobloxGui.Modules.Chrome.ChromeShared.Unibar.Constants)).TILTMENU_SHORTCUTBAR_ID)
                    return
                end

                return
            end
        end

        u0.MenuStack = {}
        BindableEvent:Fire()

        if u335.FFlagAddUILessMode then
            u0:ToggleVisibility(nil, a4)
            return
        end

        u0:ToggleVisibility(a4)
    end

    function u0.ShowShield(a1)
        -- Line: 3889
        -- upvalues: u335 (upval), VRService (upval), UserInputService (upval), u299 (upval), u0 (val)
        local VREnabled = if not u335.FFlagVRFlatPresentationCoreScripts then
            UserInputService.VREnabled
        else
            VRService.VREnabled
        local v1 = if not VREnabled then u299 else 1
        u0.Shield.BackgroundTransparency = v1
    end

    function u0.HideShield(a1) -- Line: 3899; upvalues: u0 (val)
        u0.Shield.BackgroundTransparency = 1
    end

    function u0.ShowReactPage(a1) -- Line: 3903; upvalues: u0 (val)
        if u0.reactPage then
            u0.reactPageAnalytics:openPage(u0.reactPage.name)
        end

        u0.ReactPage.Visible = true
        u0.Page.Visible = false
    end

    function u0.HideReactPage(a1) -- Line: 3912; upvalues: u0 (val)
        if u0.reactPage then
            u0.reactPageAnalytics:closePage(u0.reactPage.name)
        end

        local Visible = u0.ReactPage.Visible
        u0.ReactPage.Visible = false
        u0.Page.Visible = true

        if u0.Pages.CurrentPage and Visible and u0.Visible then
            u0.Pages.CurrentPage:SelectARow(true)
        end
    end

    function u0.MountReactPage(a1) -- Line: 3926; upvalues: ReactPageSignal (upval), u0 (val), ReactRoblox (upval)
        ReactPageSignal(false).setCurrentReactPage(nil)

        if u0.reactPageRoot then
            u0:UnmountReactPage()
        end

        u0.reactPageRoot = ReactRoblox.createRoot(u0.ReactPage)
    end

    function u0.UnmountReactPage(a1) -- Line: 3934; upvalues: u0 (val)
        if u0.reactPageRoot then
            u0.reactPageRoot:unmount()

            u0.reactPageRoot = nil
        end
    end

    function u0.CloseReactPage(a1) -- Line: 3941; upvalues: u0 (val)
        u0:HideReactPage()
        u0:UnmountReactPage()
    end

    function u0.SwitchToReactPage(a1, a2, a3, a4) -- Line: 3946; upvalues: u0 (val); types: a1: table, a4: boolean?
        if a4 then
            u0:UnmountReactPage()
        elseif a2 then
            u0.reactPage = a2

            if not u0.reactPageRoot then
                u0:MountReactPage()
            end

            u0.reactPageRoot:render((a2:createPage(a3)))
        end

        u0:ShowReactPage()
    end

    u0.GameSettingsPageReorderIXPFetched = false
    local u392 = nil
    local u393 = nil

    local function enableVR() -- Line: 3964; upvalues: CorePackages (upval), u0 (val), u392 (ref)
        local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
        local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D
        local SettingsMenu = Panel3D.Get("SettingsMenu")

        SettingsMenu:ResizeStuds(4, 4, 250)
        SettingsMenu:SetType(Panel3D.Type.Standard)
        SettingsMenu:SetVisible(false)
        SettingsMenu:SetCanFade(false)

        u0.ClippingShield.Parent = SettingsMenu:GetGUI()
        u0.Shield.Parent.ClipsDescendants = false
        u0.VRShield.Visible = true

        u0:HideShield()

        u392 = u0.SettingsShowSignal:connect(function(a1) -- Line: 3978; upvalues: SettingsMenu (val), VRHub (val)
            if a1 then
                SettingsMenu:SetVisible(true)
                VRHub:FireModuleOpened("SettingsMenu")

                return
            end

            SettingsMenu:SetVisible(false)
            VRHub:FireModuleClosed("SettingsMenu")
        end)
        VRHub.ModuleOpened.Event:connect(function(a1) -- Line: 3990; upvalues: u0 (upval)
            if a1 ~= "SettingsMenu" then
                u0:SetVisibility(false)
            end
        end)
    end

    local function disableVR()
        -- Line: 3996
        -- upvalues: u0 (val), RobloxGui (upval), u392 (ref), u393 (ref), CorePackages (upval)
        u0.ClippingShield.Parent = RobloxGui
        u0.Shield.Parent.ClipsDescendants = true
        u0.VRShield.Visible = false

        u0:ShowShield()

        if u392 then
            u392:disconnect()

            u392 = nil
        end

        if u393 then
            u393:disconnect()

            u393 = nil
        end

        require(CorePackages.Workspace.Packages.VrCommon).Panel3D.Get("SettingsMenu"):SetVisible(false)
    end

    local function refreshForSpatialUI()
        -- Line: 4016
        -- upvalues: onScreenSizeChanged (val), u0 (val), Theme (upval), GuiService (upval)
        onScreenSizeChanged()

        u0.MenuContainer.BackgroundTransparency = (Theme.transparency("MenuContainer", 1))
            * GuiService.PreferredTransparency
    end

    local function OnVREnabled(a1)
        -- Line: 4021
        -- upvalues: u335 (upval), VRService (upval), UserInputService (upval), u0 (val), onScreenSizeChanged (val)
        -- upvalues: Theme (upval), GuiService (upval), enableVR (val), disableVR (val)
        if a1 == "VREnabled" then
            local VREnabled = if not u335.FFlagVRFlatPresentationCoreScripts then
                UserInputService.VREnabled
            else
                VRService.VREnabled

            if VREnabled then
                if not u335.isInExperienceUIVREnabled then
                    enableVR()
                    return
                end

                u0.SettingsUIDelegate:enableVR()
                onScreenSizeChanged()

                u0.MenuContainer.BackgroundTransparency = (Theme.transparency("MenuContainer", 1))
                    * GuiService.PreferredTransparency

                return
            end

            if u335.isInExperienceUIVREnabled then
                u0.SettingsUIDelegate:disableVR()
                onScreenSizeChanged()

                u0.MenuContainer.BackgroundTransparency = (Theme.transparency("MenuContainer", 1))
                    * GuiService.PreferredTransparency

                return
            end

            disableVR()
        end
    end

    if not u335.FFlagVRFlatPresentationCoreScripts then
        UserInputService.Changed:connect(OnVREnabled)
    else
        (VRService:GetPropertyChangedSignal("VREnabled")):Connect(function()
            -- Line: 4042
            -- upvalues: OnVREnabled (val)
            OnVREnabled("VREnabled")
        end)
    end

    OnVREnabled("VREnabled")
    u0.ResetCharacterPage:SetHub(u0)

    if InExperienceCapabilities.canNavigateHome then
        u0.LeaveGamePage:SetHub(u0)
    end

    if u335.GetFFlagEnableLeaveGameUpsellEntrypoint() then
        u0.LeaveGameUpsellPage:SetHub(u0)
    end

    u0.GameSettingsPage = require(RobloxGui.Modules.Settings.Pages.GameSettingsWrapper)
    u0.GameSettingsPage:SetHub(u0)

    u0.ReportAbusePage = require(RobloxGui.Modules.Settings.Pages.ReportAbuseMenuContainerPage)
    u0.ReportAbusePage:SetHub(u0)

    u0.ReportSentPage = require(RobloxGui.Modules.Settings.Pages.ReportSentPage)
    u0.ReportSentPage:SetHub(u0)

    u0.ReportSentPageV2 = require(RobloxGui.Modules.Settings.Pages.ReportSentPageV2)
    u0.ReportSentPageV2:SetHub(u0)

    u0.HelpPage = require(RobloxGui.Modules.Settings.Pages.HelpWrapper)
    u0.HelpPage:SetHub(u0)

    if u335.FFlagHelpPageIXPExposure then
        u0.HelpPageIXPFetched = false
    end

    if InExperienceCapabilities.canListPeopleInSameServer then
        u0.PlayersPage = require(RobloxGui.Modules.Settings.Pages.PeopleWrapper)
        u0.PlayersPage:SetHub(u0)
    end

    if u335.FFlagAddIEMProfilePage then
        u0.PlayerProfilePage = require(RobloxGui.Modules.Settings.Pages.PlayerProfile)
    end

    if not u335.isExitModalRemoved and isSubjectToDesktopPolicies() then
        u0.ExitModalPage = require(RobloxGui.Modules.Settings.Pages.ExitModal)
        u0.ExitModalPage:SetHub(u0)
    end

    if not u335.FFlagRemoveLeaveGameToHomePage
        and isSubjectToDesktopPolicies()
        and InExperienceCapabilities.canNavigateHome then
        u0.LeaveGameToHomePage = require(RobloxGui.Modules.Settings.Pages.LeaveGameToHome)
        u0.LeaveGameToHomePage:SetHub(u0)
    end

    local v2 = CapturesPolicy.PolicyImplementation.read()
    local v3 = if not v2 then false else CapturesPolicy.Mapper(v2).eligibleForCapturesFeature()
    local isInExperienceUIVREnabled = u335.isInExperienceUIVREnabled and u335.FFlagFixSpatialUICaptures
    local v4 = if not u335.FFlagUseUIOverlayForCloudPlay then nil else getCloudClientService()

    if not v4 or not v4.IsCloudClient then
        if v3 and (if not isInExperienceUIVREnabled then true else not isSpatial()) then
            CapturesPageWrapper_2 = require(RobloxGui.Modules.Settings.Pages.CapturesPageWrapper)
            u0.CapturesApp = CapturesApp

            u0.CapturesApp.mountMenuPage(
                CapturesPageWrapper_2.Page,
                function() -- Line: 4118; upvalues: u0 (val)
                    u0:SetVisibility(false, true)
                end,
                u335.ChromeEnabled
            )

            u0.CapturesPage = CapturesPageWrapper_2
            u0.CapturesPage:ConnectHubToApp(u0, u0.PageViewClipper, u0.CapturesApp)
        end
    elseif if not isInExperienceUIVREnabled then true else not isSpatial() then
        local CapturesPageWrapper = require(RobloxGui.Modules.Settings.Pages.CapturesPageWrapper)
        CapturesPageWrapper:ShowUnavailable(u0, u0.PageViewClipper)

        u0.CapturesPage = CapturesPageWrapper
    elseif v3 and (if not isInExperienceUIVREnabled then true else not isSpatial()) then
        CapturesPageWrapper_2 = require(RobloxGui.Modules.Settings.Pages.CapturesPageWrapper)
        u0.CapturesApp = CapturesApp

        u0.CapturesApp.mountMenuPage(
            CapturesPageWrapper_2.Page,
            function() -- Line: 4118; upvalues: u0 (val)
                u0:SetVisibility(false, true)
            end,
            u335.ChromeEnabled
        )

        u0.CapturesPage = CapturesPageWrapper_2
        u0.CapturesPage:ConnectHubToApp(u0, u0.PageViewClipper, u0.CapturesApp)
    end

    if u335.FFlagIntegrateTraversalHistoryInSideSheet then
        u0.TraversalHistoryPage = require(RobloxGui.Modules.Settings.Pages.TraversalHistoryWrapper)()
        u0.TraversalHistoryPage:SetHub(u0)
    end

    if u0.PlayersPage then
        u0:AddPage(u0.PlayersPage)
    end

    u0:AddPage(u0.ResetCharacterPage)

    if u0.LeaveGamePage then
        u0:AddPage(u0.LeaveGamePage)
    end

    if u335.GetFFlagEnableLeaveGameUpsellEntrypoint() and u0.LeaveGameUpsellPage then
        u0:AddPage(u0.LeaveGameUpsellPage)
    end

    u0:AddPage(u0.GameSettingsPage)

    if u0.CapturesPage then
        u0:AddPage(u0.CapturesPage)
    end

    if u0.ReportAbusePage then
        u0:AddPage(u0.ReportAbusePage)
    end

    if u0.ReportSentPage then
        u0:AddPage(u0.ReportSentPage)
    end

    if u0.ReportSentPageV2 then
        u0:AddPage(u0.ReportSentPageV2)
    end

    u0:AddPage(u0.HelpPage)

    if not u335.isExitModalRemoved and u0.ExitModalPage then
        u0:AddPage(u0.ExitModalPage)
    end

    if not u335.FFlagRemoveLeaveGameToHomePage and u0.LeaveGameToHomePage then
        u0:AddPage(u0.LeaveGameToHomePage)
    end

    if u0.TraversalHistoryPage then
        u0:AddPage(u0.TraversalHistoryPage)
    end

    u0:InitInPage((u0:GetFirstPageWithTabHeader()))

    if not u335.isNewInGameMenuEnabled() then
        if not u335.FFlagAddUILessMode or u335.FIntAddUILessModeVariant == 0 then
            local v5 = ContextActionService
            local Escape = Enum.KeyCode.Escape

            v5:BindCoreAction(
                "RBXEscapeMainMenu",
                function(a1, a2, a3)
                    -- Line: 4183
                    -- upvalues: u335 (upval), isPioneerLaunch (upval), GetSwitchServerStore (upval)
                    -- upvalues: isSideSheetEnabled (upval), getSideSheetVisibility (upval)
                    -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
                    -- upvalues: getIsPeoplePageOpen (upval), FFlagKeepSideSheetOpenBesideMenu (upval)
                    -- upvalues: shouldInsetMenuForSideSheet (val), u0 (val), toggleSideSheet (upval), Constants (upval)
                    if a2 ~= Enum.UserInputState.Begin then
                        return
                    end

                    if not u335.FFlagShowSwitchServerButton and not isPioneerLaunch() then
                        if not isSideSheetEnabled then
                            if u335.FFlagAddUILessMode then
                                u0:PopMenu(false, true, Constants.AnalyticsMenuOpenTypes.Keyboard)
                                return
                            end

                            u0:PopMenu(false, true)

                            return
                        end

                        if not getSideSheetVisibility() then
                            if u0.MenuStack and #u0.MenuStack > 0 then
                                if u335.FFlagAddUILessMode then
                                    u0:PopMenu(false, true, Constants.AnalyticsMenuOpenTypes.Keyboard)
                                    return
                                end

                                u0:PopMenu(false, true)

                                return
                            end

                            toggleSideSheet(true)

                            return
                        end

                        if FFlagSideSheetOpenPeoplePage
                            and getDidSideSheetOpenWithPeoplePage()
                            and getIsPeoplePageOpen() then
                            u0:SetVisibility(false)
                            return
                        end

                        if FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet() then
                            u0:SetVisibility(false)
                            return
                        end

                        toggleSideSheet(false)

                        return
                    end

                    if GetSwitchServerStore(false).isConfirmationOpen(false) then
                        return
                    end

                    if not isSideSheetEnabled then
                        if u335.FFlagAddUILessMode then
                            u0:PopMenu(false, true, Constants.AnalyticsMenuOpenTypes.Keyboard)
                            return
                        end

                        u0:PopMenu(false, true)

                        return
                    end

                    if not getSideSheetVisibility() then
                        if u0.MenuStack and #u0.MenuStack > 0 then
                            if u335.FFlagAddUILessMode then
                                u0:PopMenu(false, true, Constants.AnalyticsMenuOpenTypes.Keyboard)
                                return
                            end

                            u0:PopMenu(false, true)

                            return
                        end

                        toggleSideSheet(true)

                        return
                    end

                    if FFlagSideSheetOpenPeoplePage
                        and getDidSideSheetOpenWithPeoplePage()
                        and getIsPeoplePageOpen() then
                        u0:SetVisibility(false)
                        return
                    end

                    if FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet() then
                        u0:SetVisibility(false)
                        return
                    end

                    toggleSideSheet(false)
                end,
                false,
                Escape
            )
        end
    end

    local u804 = (require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.teamCreateUtils)).isViewer()
    GuiService.ShowLeaveConfirmation:connect(function()
        -- Line: 4232
        -- upvalues: u804 (val), isSideSheetEnabled (upval), getSideSheetVisibility (upval)
        -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getDidSideSheetOpenWithPeoplePage (upval)
        -- upvalues: getIsPeoplePageOpen (upval), FFlagKeepSideSheetOpenBesideMenu (upval)
        -- upvalues: shouldInsetMenuForSideSheet (val), u0 (val), toggleSideSheet (upval), Constants (upval)
        if u804 then
            return
        end

        if not isSideSheetEnabled then
            if #u0.MenuStack == 0 then
                u0:SetVisibility(true, nil, nil, nil, Constants.AnalyticsMenuOpenTypes.GamepadLeaveGame)
                u0:SwitchToPage(u0:GetFirstPageWithTabHeader(), nil, 1)

                return
            end

            u0:PopMenu(false, true)

            return
        end

        if not getSideSheetVisibility() then
            if #u0.MenuStack > 0 then
                u0:PopMenu(false, true)
                return
            end

            toggleSideSheet(true)

            return
        end

        if FFlagSideSheetOpenPeoplePage and getDidSideSheetOpenWithPeoplePage() and getIsPeoplePageOpen() then
            u0:SetVisibility(false)
            return
        end

        if FFlagKeepSideSheetOpenBesideMenu and shouldInsetMenuForSideSheet() then
            u0:SetVisibility(false)
            return
        end

        toggleSideSheet(false)
    end)

    ContextActionService:BindCoreAction("Open Dev Console", toggleDevConsole, false, Enum.KeyCode.F9)
    ContextActionService:BindCoreAction("Show Quick Profiler", toggleQuickProfilerFromHotkey, false, Enum.KeyCode.F7)

    UserInputService.InputBegan:connect(function(a1) -- Line: 4279; upvalues: u0 (val), GuiService (upval)
        if a1.KeyCode == Enum.KeyCode.Left
            or a1.KeyCode == Enum.KeyCode.Right
            or a1.KeyCode == Enum.KeyCode.Up then
            if u0.Visible
                and u0.Active
                and u0.Pages.CurrentPage
                and GuiService.SelectedCoreObject == nil then
                u0.Pages.CurrentPage:SelectARow()
            end
        elseif a1.KeyCode == Enum.KeyCode.Down
            and u0.Visible
            and u0.Active
            and u0.Pages.CurrentPage
            and GuiService.SelectedCoreObject == nil then
            u0.Pages.CurrentPage:SelectARow()
        end
    end)

    local u901 = false

    local function logExitModalIXPExposureOnce()
        -- Line: 4293
        -- upvalues: u901 (ref), IXPServiceWrapper (upval), u335 (upval)
        if u901 then
            return
        end

        u901 = true
        IXPServiceWrapper:LogFlagLinkedUserLayerExposure((u335.GetFStringExitModalIXPLayer()))
    end

    if not u335.isExitModalRemoved then
        if u0.ExitModalPage then
            function showExitModal()
                -- Line: 4320
                -- upvalues: u335 (upval), u901 (ref), IXPServiceWrapper (upval), u0 (val)
                -- upvalues: removeBottomBarBindings (val)
                if u335.FFlagEnableExitModalExposure and not u901 then
                    u901 = true
                    IXPServiceWrapper:LogFlagLinkedUserLayerExposure((u335.GetFStringExitModalIXPLayer()))
                end

                u0.HubBar.Visible = false
                removeBottomBarBindings()

                if not u0:GetVisibility() then
                    u0:SetVisibility(true, nil, u0.ExitModalPage, false)
                    return
                end

                u0:AddToMenuStack(u0.Pages.CurrentPage)
                u0:SwitchToPage(u0.ExitModalPage, nil, 1, true)
            end

            function handleNativeExit()
                -- Line: 4333
                -- upvalues: u0 (val), u335 (upval), PerfUtils (upval), showExitModal (val)
                if u0:GetVisibility() and u0.Pages.CurrentPage == u0.ExitModalPage then
                    if u335.FFlagEnableInGameMenuDurationLogger then
                        PerfUtils.leavingGame()
                    end

                    if u0.BottomButtonFrameRoot then
                        u0.BottomButtonFrameRoot:unmount()

                        u0.BottomButtonFrameRoot = nil
                    end

                    if u0.PlayersPage then
                        u0.PlayersPage:UnmountMenuButtonsContainer()
                    end

                    u0.ExitModalPage.LeaveAppFunc(true)

                    return
                end

                showExitModal()
            end

            game:GetService("GuiService").NativeClose:Connect(handleNativeExit)

            if u0.FullScreenTitleBar then
                u0.FullScreenTitleBar = SettingsFullScreenTitleBar.update(
                    u0.FullScreenTitleBar,
                    {onClose = handleNativeExit}
                )
            end
        end
    elseif isSubjectToDesktopPolicies() then
        (game:GetService("GuiService")).NativeClose:Connect(function()
            -- Line: 4302
            -- upvalues: u335 (upval), u901 (ref), IXPServiceWrapper (upval), leaveGame (upval)
            if u335.FFlagEnableExitModalExposure and not u901 then
                u901 = true
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure((u335.GetFStringExitModalIXPLayer()))
            end

            leaveGame(
                false,
                {shouldNativeExit = true}
            )
        end)

        if u0.FullScreenTitleBar then
            u0.FullScreenTitleBar = SettingsFullScreenTitleBar.update(
                u0.FullScreenTitleBar,
                {
                    onClose = function()
                        -- Line: 4311
                        -- upvalues: u335 (upval), u901 (ref), IXPServiceWrapper (upval), leaveGame (upval)
                        if u335.FFlagEnableExitModalExposure and not u901 then
                            u901 = true
                            IXPServiceWrapper:LogFlagLinkedUserLayerExposure((u335.GetFStringExitModalIXPLayer()))
                        end

                        leaveGame(
                            false,
                            {shouldNativeExit = true}
                        )
                    end,
                }
            )
        end
    elseif u0.ExitModalPage then
        function showExitModal()
            -- Line: 4320
            -- upvalues: u335 (upval), u901 (ref), IXPServiceWrapper (upval), u0 (val), removeBottomBarBindings (val)
            if u335.FFlagEnableExitModalExposure and not u901 then
                u901 = true
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure((u335.GetFStringExitModalIXPLayer()))
            end

            u0.HubBar.Visible = false
            removeBottomBarBindings()

            if not u0:GetVisibility() then
                u0:SetVisibility(true, nil, u0.ExitModalPage, false)
                return
            end

            u0:AddToMenuStack(u0.Pages.CurrentPage)
            u0:SwitchToPage(u0.ExitModalPage, nil, 1, true)
        end

        function handleNativeExit()
            -- Line: 4333
            -- upvalues: u0 (val), u335 (upval), PerfUtils (upval), showExitModal (val)
            if u0:GetVisibility() and u0.Pages.CurrentPage == u0.ExitModalPage then
                if u335.FFlagEnableInGameMenuDurationLogger then
                    PerfUtils.leavingGame()
                end

                if u0.BottomButtonFrameRoot then
                    u0.BottomButtonFrameRoot:unmount()

                    u0.BottomButtonFrameRoot = nil
                end

                if u0.PlayersPage then
                    u0.PlayersPage:UnmountMenuButtonsContainer()
                end

                u0.ExitModalPage.LeaveAppFunc(true)

                return
            end

            showExitModal()
        end

        game:GetService("GuiService").NativeClose:Connect(handleNativeExit)

        if u0.FullScreenTitleBar then
            u0.FullScreenTitleBar = SettingsFullScreenTitleBar.update(
                u0.FullScreenTitleBar,
                {onClose = handleNativeExit}
            )
        end
    end

    if u335.GetFFlagEnableAppChatInExperience() then
        local u978 = nil
        u0.SettingsShowSignal:connect(function(a1)
            -- Line: 4360
            -- upvalues: u978 (ref), InExperienceAppChatModal (upval), u335 (upval)
            -- upvalues: isAppChatShownBesideSideSheet (upval), u0 (val)
            if a1 then
                u978 = InExperienceAppChatModal.default.visibilitySignal.Event:Connect(function(a1)
                    -- Line: 4362
                    -- upvalues: u335 (upval), isAppChatShownBesideSideSheet (upval), u0 (upval)
                    if u335.FFlagAppChatLeaveMenuHandoffToSideSheet and isAppChatShownBesideSideSheet() then
                        return
                    end

                    if a1 and u0.Visible then
                        u0:SetVisibility(false, true)
                    end
                end)
                return
            end

            if u978 then
                u978:Disconnect()

                u978 = nil
            end
        end)
    end

    u0.InExperienceMenuReact = Create("Folder")({Name = "InExperienceMenuReact", Parent = u0.ClippingShield})
    ;(ReactRoblox.createRoot(u0.InExperienceMenuReact)):render(
        (React.createElement(
            InExperienceMenuReact,
            nil,
            {
                InExperienceMenuReactPage = React.createElement(
                    InExperienceMenuReactPage,
                    {
                        onMount = function() -- Line: 4389; upvalues: u0 (val)
                            u0:SwitchToReactPage(nil, nil, true)
                        end,
                        onUnmount = function() -- Line: 4390; upvalues: u0 (val), ReactPageSignal (upval)
                            u0:CloseReactPage()
                            ReactPageSignal(false).setCurrentReactPage(nil)
                        end,
                        mountTo = u0.ReactPage,
                    }
                ),
            }
        ))
    )

    return u0
end

local u1311 = {
    ModuleName = "SettingsMenu",
    KeepVRTopbarOpen = true,
    VRIsExclusive = true,
    VRClosesNonExclusive = true,
    SetVisibility = nil,
}

VRHub:RegisterModule(u1311)

VRHub.ModuleOpened.Event:connect(function(a1) -- Line: 4413; upvalues: u1311 (val), VRHub (val)
    if a1 ~= u1311.ModuleName and VRHub:GetModule(a1).VRIsExclusive then
        u1311:SetVisibility(false)
    end
end)

local u1333 = CreateSettingsHub()

if FFlagSideSheetOpenPeoplePage or FFlagKeepSideSheetOpenBesideMenu then
    setupPeoplePageOpenTracking(u1333)
end

if FFlagSideSheetOpenPeoplePage then
    v11(u1333)
end

if FFlagKeepSideSheetOpenBesideMenu then
    setupMenuBesideSideSheet(u1333)
end

function u1311.GetExperienceControlStore(a1) -- Line: 4434; upvalues: u1333 (val)
    return u1333:GetExperienceControlStore()
end

function u1311.SetVisibility(a1, a2, a3, a4, a5, a6) -- Line: 4438; upvalues: u1333 (val)
    u1333:SetVisibility(a2, a3, a4, a5, a6)
end

function u1311.SetBackgroundVisibility(a1, a2, a3) -- Line: 4442; upvalues: u1333 (val)
    u1333:SetBackgroundVisibility(a2, a3)
end

function u1311.ToggleVisibility(a1, a2, a3) -- Line: 4446; upvalues: u1333 (val)
    u1333:ToggleVisibility(a2, a3)
end

function u1311.SwitchToPage(a1, a2, a3, a4, a5)
    -- Line: 4450
    -- upvalues: FFlagKeepSideSheetOpenBesideMenu (val), u1333 (val)
    if FFlagKeepSideSheetOpenBesideMenu then
        u1333:SwitchToPage(a2, a3, if a4 ~= nil then a4 else 1, a5)
        return
    end

    u1333:SwitchToPage(a2, a3, 1)
end

if u335.FFlagAddUILessMode and u335.FIntAddUILessModeVariant ~= 0 then
    function u1311.PopMenu(a1, a2, a3, a4) -- Line: 4460; upvalues: u1333 (val)
        return u1333:PopMenu(a2, a3, a4)
    end
end

function u1311.GetVisibility(a1) -- Line: 4465; upvalues: u1333 (val)
    return u1333.Visible
end

function u1311.ShowShield(a1) -- Line: 4469; upvalues: u1333 (val)
    u1333:ShowShield()
end

function u1311.HideShield(a1) -- Line: 4473; upvalues: u1333 (val)
    u1333:HideShield()
end

function u1311.GetRespawnBehaviour(a1) -- Line: 4477; upvalues: u1333 (val)
    return u1333:GetRespawnBehaviour()
end

function u1311.CloseReactPage(a1) -- Line: 4481; upvalues: u1333 (val)
    u1333:CloseReactPage()
end

function u1311.SwitchToReactPage(a1, a2, a3, a4) -- Line: 4485; upvalues: u1333 (val)
    u1333:SwitchToReactPage(a2, a3, a4)
end

if u335.FFlagAddInviteFriendsIntegration then
    function u1311.InviteToGame(a1) -- Line: 4490; upvalues: u1333 (val)
        u1333:InviteToGame()
    end
end

u1311.RespawnBehaviourChangedEvent = u1333.RespawnBehaviourChangedEvent
u1311.SettingsShowSignal = u1333.SettingsShowSignal
u1311.CurrentPageSignal = u1333.CurrentPageSignal
u1311.SettingsShowEvent = Instance.new("BindableEvent")

u1333.SettingsShowSignal:connect(function(a1) -- Line: 4503; upvalues: u1311 (val)
    u1311.SettingsShowEvent:Fire(a1)
end)

u1311.Instance = u1333

return u1311