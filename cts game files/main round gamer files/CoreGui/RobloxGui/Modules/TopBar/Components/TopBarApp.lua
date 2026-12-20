-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.TopBarApp
-- Decompile time: 187.96 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local ContextActionService = game:GetService("ContextActionService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")

game:GetService("Players")

local VRService = game:GetService("VRService")
local TextChatService = game:GetService("TextChatService")
local TweenService = game:GetService("TweenService")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local Foundation = require(CorePackages.Packages.Foundation)
local Image = Foundation.Image
local View = Foundation.View
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Interactable = UIBlox.Core.Control.Interactable
local ControlState = UIBlox.Core.Control.Enum.ControlState
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local FFlagCoreUiMigrateUIBloxToFoundation = SharedFlags.FFlagCoreUiMigrateUIBloxToFoundation
local FFlagEnableTeamTestLua = SharedFlags.FFlagEnableTeamTestLua
local Images = UIBlox.App.ImageSet.Images
local u106 = if not FFlagCoreUiMigrateUIBloxToFoundation then
    Images["icons/controls/close-ingame"]
else
    "icons/controls/close-ingame"
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local BuildExperience = require(CorePackages.Workspace.Packages.BuildExperience)
local BuildModeLaunch = require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local Songbird = require(CorePackages.Workspace.Packages.Songbird)
local Traversal = (require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)).Traversal
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local Stores = CoreGuiCommon.Stores
local withLocalization = require(CorePackages.Workspace.Packages.Localization).withLocalization
local Constants = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local Presentation = script.Parent.Presentation
local BuildPillMenuPortalHost = BuildExperience.BuildPillMenuPortalHost
local MenuIcon = require(Presentation.MenuIcon)
local ChatIcon = require(Presentation.ChatIcon)
local MoreMenu = require(Presentation.MoreMenu)
local HealthBar = require(Presentation.HealthBar)
local HurtOverlay = require(Presentation.HurtOverlay)
local GamepadNavigationDialog = require(Presentation.GamepadNavigationDialog)
local HeadsetMenu = require(Presentation.HeadsetMenu)
local HeadsetDisconnectDialog = CoreGuiCommon.Components.HeadsetDisconnectDialog
local PlaytestModeTooltip = require(Presentation.PlaytestModeTooltip)
local UnpublishedPlaytestModeTooltip = BuildExperience.UnpublishedPlaytestModeTooltip
local TraversalBackButton = require(script.Parent.TraversalBackButton)
local Chrome = script.Parent.Parent.Parent.Chrome
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local PlaytestModeThemeProvider = require(Chrome.ChromeShared.Unibar.PlaytestModeThemeProvider)
local FFlagEnablePlaytestModeUnibar = SharedFlags.FFlagEnablePlaytestModeUnibar
local FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay
local FFlagEnableUISelector = CoreGuiCommon.Flags.FFlagEnableUISelector
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas
local FFlagAddUILessMode = SharedFlags.FFlagAddUILessMode
local FIntAddUILessModeVariant = SharedFlags.FIntAddUILessModeVariant
local u241 = game:DefineFastInt("UILessTooltipDuration", 10)
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommon.Flags.FFlagTopBarSignalizeMenuOpen
local FFlagTopBarSignalizeScreenSize = CoreGuiCommon.Flags.FFlagTopBarSignalizeScreenSize
local FFlagAddTraversalBackButton = Traversal.Flags.FFlagAddTraversalBackButton
local u253 = game:DefineFastFlag("UseNewHeadsetDisconnectDialog", false)
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
local u261 = InExperienceShop.FFlagEnableExperienceShopGlobalIcon and FFlagEnableInExperienceShop
local FFlagCenterInExperienceShopWindow = InExperienceShop.FFlagCenterInExperienceShopWindow
local FFlagExperienceShopNewIconography = InExperienceShop.FFlagExperienceShopNewIconography
local FFlagEnableFreeTrialTopBarChip = InExperienceShop.FFlagEnableFreeTrialTopBarChip
local ShopGlobalIcon = InExperienceShop.ShopGlobalIcon
local FreeTrialChipHost = require(Presentation.FreeTrialChipHost)
local FFlagTopBarShopIconV2 = require(script.Parent.Parent.Flags.FFlagTopBarShopIconV2)
local u280 = nil

if FFlagTopBarShopIconV2 then
    u280 = require(Presentation.ShopIcon)
end

local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagExperienceAgeRatingBadge = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagExperienceAgeRatingBadge
local ExperienceAgeRatingBadge = require(CorePackages.Workspace.Packages.InExperienceTopBar.ExperienceAgeRatingBadge)
local InExperienceCloudPlay = CorePackages.Workspace.Packages.InExperienceCloudPlay
local FFlagEnableRestyleTopBar = require(InExperienceCloudPlay.FFlagEnableRestyleTopBar)
local RestyleTimer = if not FFlagEnableRestyleTopBar then nil else require(Presentation.RestyleTimer)
local ExperienceAgeRatingPolicy = require(script.Parent.Parent.ExperienceAgeRatingPolicy)
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local isPioneerLaunch = (require(CorePackages.Workspace.Packages.PioneerUtils)).isPioneerLaunch
local u344 = isSideSheetEnabled

if u344 then
    u344 = FFlagShowSwitchServerButton

    if not u344 then
        u344 = isPioneerLaunch()
    end
end

local SwitchServer = require(CorePackages.Workspace.Packages.SwitchServer)
local SwitchServerConfirmation = SwitchServer.SwitchServerConfirmation
local GetSwitchServerStore = SwitchServer.GetSwitchServerStore
local u368 = nil
local u380 = nil
local u388 = nil

if Enabled() then
    u368 = require(Chrome.ChromeShared.Unibar)
end

if game:GetEngineFeature("InGameChromeSignalAPI") then
    u380 = require(Chrome.ChromeShared.Service.KeepOutAreasHandler)

    if Enabled() then
        u388 = require(Chrome.ChromeShared.Analytics)
    end
end

local u401 = nil
local u407 = nil
local u417 = nil

if Enabled() then
    u401 = require(Chrome.ChromeShared.Service.LocalStore)
    u407 = require(Chrome.ChromeShared.Unibar.Constants)

    if u261 then
        u417 = require(Chrome.Integrations.CommonIcon)
    end
end

local u434 = FFlagTopBarShopIconV2

if u434 then
    u434 = FFlagAddTraversalBackButton

    if u434 then
        u434 = Enabled()
    end
end

local Connection = require(script.Parent.Connection)
local Parent = Presentation.Parent.Parent
local Constants_2 = require(Parent.Constants)
local SetScreenSize = require(Parent.Actions.SetScreenSize)
local SetKeepOutArea = require(Parent.Actions.SetKeepOutArea)
local RemoveKeepOutArea = require(Parent.Actions.RemoveKeepOutArea)
local MenuIconContext = if not Enabled() then
    nil
else
    if FFlagEnableConsoleExpControls then
        require(script.Parent.MenuIconContext)
    else
        if not FFlagExperienceAgeRatingBadge then nil else require(script.Parent.MenuIconContext)
local u524 = nil
local u486 = nil
local FFlagAddMenuNavigationToggleDialog = nil
local u488 = nil

if not Enabled() or not FFlagEnableConsoleExpControls then
    u524 = require(Presentation.GamepadMenu)
else
    u486 = require(script.Parent.GamepadConnector)
    FFlagAddMenuNavigationToggleDialog = SharedFlags.FFlagAddMenuNavigationToggleDialog
    u488 = require(Presentation.GamepadMenu.MenuNavigationToggleDialog)
end

local FFlagResponsiveUnitsDeprecateTenFoot = SharedFlags.FFlagResponsiveUnitsDeprecateTenFoot
local TenFootInterface = require(RobloxGui.Modules.TenFootInterface)
local isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled)
local isNewTiltIconEnabled = require(RobloxGui.Modules.isNewTiltIconEnabled)
local FFlagGamepadNavigationDialogABTest = require(Parent.Flags.FFlagGamepadNavigationDialogABTest)
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local PartyMicBinder = require(script.Parent.Parent.Parent.Chrome.Integrations.Party.PartyMicBinder)
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice = SharedFlags.GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local u594 = nil

if game:GetEngineFeature("VoiceChatSupported")
    and GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice()
    and Enabled() then
    u594 = require(script.Parent.Parent.Parent.Chrome.Integrations.JoinVoiceBinder)
end

local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local VoiceStateContext = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local u609 = Enabled()
local VRBottomUnibar = if not isInExperienceUIVREnabled then
    require(RobloxGui.Modules.VR.VRBottomBar.VRBottomBar)
else
    if not Enabled() then
        require(RobloxGui.Modules.VR.VRBottomBar.VRBottomBar)
    else
        require(script.Parent.VRBottomUnibar)

local function selectMenuOpen(a1) -- Line: 212
    return a1.displayOptions.menuOpen or a1.displayOptions.inspectMenuOpen
end

local function canShowAssistantBuild() -- Line: 216; upvalues: BuildModeLaunch (val), VRService (val)
    return BuildModeLaunch:hasBuildMode() and not VRService.VREnabled
end

local v1 = Roact.PureComponent:extend("TopBarApp")
v1.validateProps = t.strictInterface({
    menuOpen = if not FFlagTopBarSignalizeMenuOpen then t.optional(t.boolean) else nil,
    inspectMenuOpen = if not FFlagTopBarSignalizeMenuOpen then t.optional(t.boolean) else nil,
    setScreenSize = if not FFlagTopBarSignalizeScreenSize then t.callback else nil,
    setKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then t.callback else nil,
    removeKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then t.callback else nil,
    showGameAgeRating = t.optional(t.boolean),
})

function v1.init(a1)
    -- Line: 234
    -- upvalues: Roact (val), Signals (val), Display (val), FFlagAddUILessMode (val), Stores (val)
    -- upvalues: FIntAddUILessModeVariant (val), TweenService (val), u401 (ref), u407 (ref), u241 (val)
    -- upvalues: SettingsHub (val), Constants (val), ContextActionService (val), FFlagTopBarSignalizeMenuOpen (val)
    -- upvalues: SettingsShowSignal (val), FFlagTopBarSignalizeKeepOutAreas (val), CoreGuiCommon (val)
    -- upvalues: FFlagExperienceAgeRatingBadge (val), isSpatial (val), React (val), ExperienceAgeRatingPolicy (val)
    -- upvalues: FFlagEnableFreeTrialTopBarChip (val), u486 (ref), Enabled (val), Chrome (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), u261 (val), u434 (val), InExperienceShop (val)
    -- upvalues: FFlagCenterInExperienceShopWindow (val), TextChatService (val), u344 (val), GetSwitchServerStore (val)
    local v1, v2 = Roact.createBinding(UDim2.new())
    a1.unibarRightSidePosition = v1
    a1.setUnibarRightSidePosition = v2
    v1, v2 = Roact.createBinding(false)
    a1.closeButtonState = v1
    a1.setCloseButtonState = v2
    a1.disposeUiScaleEffect = Signals.createEffect(function(a1_2) -- Line: 237; upvalues: Display (upval), a1 (val)
        a1:setState({UiScale = (Display.GetDisplayStore(a1_2)).getUIScale(a1_2)})
    end)

    if FFlagAddUILessMode then
        a1.uiLessStore = Stores.GetUILessStore(false)

        if FIntAddUILessModeVariant ~= 0 then
            v1, v2 = Roact.createBinding(false)
            a1.uiLessTooltipVisible = v1
            a1.setUILessTooltipVisible = v2
            v1, v2 = Roact.createBinding(0)
            a1.uiLessTooltipTransparency = v1
            a1.setUILessTooltipTransparency = v2

            function a1.fadeOutUILessTooltip() -- Line: 251; upvalues: a1 (val), TweenService (upval)
                local NumberValue = Instance.new("NumberValue")
                NumberValue.Value = 0

                ;(NumberValue:GetPropertyChangedSignal("Value")):Connect(function()
                    -- Line: 254
                    -- upvalues: a1 (upval), NumberValue (val)
                    a1.setUILessTooltipTransparency(NumberValue.Value)
                end)

                local v1 = TweenInfo.new(0.5)
                a1.uiLessTooltipTween = TweenService:Create(
                    NumberValue,
                    v1,
                    {Value = 1}
                )

                a1.uiLessTooltipTween.Completed:Connect(function() -- Line: 261; upvalues: a1 (upval)
                    a1.setUILessTooltipVisible(false)

                    a1.uiLessTooltipTween = nil
                end)

                a1.uiLessTooltipTween:Play()
            end

            function a1.cleanupUILessTooltip() -- Line: 269; upvalues: a1 (val)
                if a1.uiLessTooltipTween then
                    a1.uiLessTooltipTween:Cancel()

                    a1.uiLessTooltipTween = nil
                end

                if a1.uiLessTooltipTimer then
                    task.cancel(a1.uiLessTooltipTimer)

                    a1.uiLessTooltipTimer = nil
                end
            end

            if a1.uiLessStore.getUILessModeEnabled(false) then
                if u401 then
                    v2 = u401.loadForLocalPlayer("NumExperiencesUserSeenUILessTooltipKey2") or 0

                    if v2 < u407.MAX_NUM_UNIVERSES_SHOWN then
                        u401.storeForLocalPlayer("NumExperiencesUserSeenUILessTooltipKey2", v2 + 1)
                    end
                end

                if true then
                    a1.setUILessTooltipVisible(true)

                    a1.uiLessTooltipTimer = task.delay(
                        u241,
                        function() -- Line: 298; upvalues: a1 (val)
                            a1.fadeOutUILessTooltip()

                            a1.uiLessTooltipTimer = nil
                        end
                    )
                end
            end

            local Escape = Enum.KeyCode.Escape
            ContextActionService:BindCoreAction(
                "ToggleUILess",
                function(a1_2, a2)
                    -- Line: 305
                    -- upvalues: a1 (val), FIntAddUILessModeVariant (upval), SettingsHub (upval), Constants (upval)
                    if a2 ~= Enum.UserInputState.Begin then
                        return
                    end

                    if not a1.uiLessStore.getUILessModeEnabled(false) then
                        SettingsHub:PopMenu(false, true, Constants.AnalyticsMenuOpenTypes.Keyboard)
                        return
                    end

                    if FIntAddUILessModeVariant == 1 then
                        a1.uiLessStore.setUIVisible(function(a1)
                            -- Line: 312
                            -- upvalues: SettingsHub (upval), Constants (upval)
                            if a1 == SettingsHub:GetVisibility() then
                                SettingsHub:PopMenu(false, true, Constants.AnalyticsMenuOpenTypes.Keyboard)
                            end

                            return not a1
                        end)

                        a1.cleanupUILessTooltip()
                        a1.setUILessTooltipVisible(false)

                        return
                    end

                    if FIntAddUILessModeVariant ~= 2 then
                        return
                    end

                    a1.uiLessStore.setUIVisible(function(a1) -- Line: 323
                        return not a1
                    end)

                    if SettingsHub:GetVisibility() then
                        SettingsHub:PopMenu(false, true, Constants.AnalyticsMenuOpenTypes.Keyboard)
                    end

                    a1.cleanupUILessTooltip()
                    a1.setUILessTooltipVisible(false)
                end,
                false,
                Escape
            )
        end
    end

    if FFlagTopBarSignalizeMenuOpen then
        v1, v2 = Roact.createBinding(false)
        a1.tiltMenuOpen = v1
        a1.setTiltMenuOpen = v2
        v1, v2 = Roact.createBinding(false)
        a1.inspectMenuOpen = v1
        a1.setInspectMenuOpen = v2
        a1.inspectMenuDisposeEffect = Signals.createEffect(function(a1_2)
            -- Line: 345
            -- upvalues: Stores (upval), a1 (val)
            a1.setInspectMenuOpen((Stores.GetInspectAndBuyStore(a1_2).getInspectAndBuyOpen(a1_2)))
        end)

        SettingsShowSignal:connect(function(a1_2) -- Line: 350; upvalues: a1 (val)
            a1.setTiltMenuOpen(a1_2)
        end)
    end

    if FFlagTopBarSignalizeKeepOutAreas then
        a1.keepOutAreasStore = CoreGuiCommon.Stores.GetKeepOutAreasStore(false)
    end

    if FFlagExperienceAgeRatingBadge then
        a1:setState({ageRatingSpatial = isSpatial()})

        v1, v2 = React.createBinding(true)
        a1.ageRatingControlsVisible = v1
        a1.setAgeRatingControlsVisible = v2
        v1, v2 = React.createBinding(0)
        a1.ageRatingControlsWidth = v1
        a1.setAgeRatingControlsWidth = v2

        function a1.onAgeRatingControlsSizeChanged(a1_2) -- Line: 362; upvalues: a1 (val); types: a1_2: userdata
            a1.setAgeRatingControlsWidth(a1_2.AbsoluteSize.X)
        end

        function a1.onAgeRatingUnibarAreaChanged(a1_2, a2, a3)
            -- Line: 365
            -- upvalues: a1 (val), FFlagTopBarSignalizeKeepOutAreas (upval)
            -- types: a1_2: string, a2: userdata, a3: userdata
            a1.setAgeRatingControlsWidth(a3.X)
            ;(if not FFlagTopBarSignalizeKeepOutAreas then a1.props.setKeepOutArea else a1.keepOutAreasStore.setKeepOutArea)(a1_2, a2, a3)
        end

        function a1.onAgeRatingAreaChanged(a1_2)
            -- Line: 372
            -- upvalues: FFlagTopBarSignalizeKeepOutAreas (upval), a1 (val), ExperienceAgeRatingPolicy (upval)
            -- types: a1_2: userdata?
            (if not FFlagTopBarSignalizeKeepOutAreas then a1.props.setKeepOutArea else a1.keepOutAreasStore.setKeepOutArea)(ExperienceAgeRatingPolicy.keepOutAreaId, if not a1_2 then Vector2.zero else a1_2.AbsolutePosition, if not a1_2 then Vector2.zero else a1_2.AbsoluteSize)
        end
    end

    if FFlagEnableFreeTrialTopBarChip then
        local v3, v4
        v2, v3 = React.createBinding(if not u486 then true else u486:getShowTopBar():get())
        a1.freeTrialShowTopBar = v2
        a1.setFreeTrialShowTopBar = v3
        v2 = true

        if FFlagAddUILessMode
            and FIntAddUILessModeVariant ~= 0
            and a1.uiLessStore
            and a1.uiLessStore.getUILessModeEnabled(false) then
            v2 = a1.uiLessStore.getUIVisible(false)
        end

        v3, v4 = React.createBinding(v2)
        a1.freeTrialUiVisible = v3
        a1.setFreeTrialUiVisible = v4
    end

    function a1.onCloseBtnStateChange(a1_2, a2) -- Line: 397; upvalues: a1 (val)
        a1.setCloseButtonState(a2)
    end

    if Enabled() then
        local Service = require(Chrome.Service)
        a1:setState({unibarAlignment = Service:orderAlignment():get()})

        if FFlagEnableConsoleExpControls then
            a1.GamepadConnector = u486
        end

        if FFlagEnableConsoleExpControls then
            a1.unibarMenuRef = React.createRef()
            a1.menuIconRef = Roact.createRef()
        end

        if u261 and not u434 then
            a1.shopGlobalIconDisposeEffect = Signals.createEffect(function(a1_2)
                -- Line: 416
                -- upvalues: InExperienceShop (upval), a1 (val)
                local GetShopGlobalIconStore = InExperienceShop.GetShopGlobalIconStore

                if not GetShopGlobalIconStore then
                    return
                end

                local v1 = GetShopGlobalIconStore(a1_2)
                a1:setState({
                    shopGlobalIconEnabled = v1.getEnabled(a1_2),
                    shopGlobalStatusIndicatorEnabled = v1.getStatusIndicatorEnabled(a1_2),
                })
            end)

            function a1.onShopGlobalIconActivated()
                -- Line: 427
                -- upvalues: FFlagCenterInExperienceShopWindow (upval), Chrome (upval), Service (val), u407 (upval)
                if FFlagCenterInExperienceShopWindow then
                    require(Chrome.Integrations.InExperienceShop.ShopWindowLayout).toggleInExperienceShopWindow()
                    return
                end

                Service:toggleWindow(u407.IN_EXPERIENCE_SHOP_ID)
            end

            local initShopGlobalIcon = InExperienceShop.initShopGlobalIcon
                and InExperienceShop.initShopGlobalIcon()
            a1.shopGlobalIconCleanup = initShopGlobalIcon
            a1.shopIsActiveMappedSignal = (require(Chrome.ChromeShared.Service.ChromeUtils)).MappedSignal.new(
                Service:onIntegrationStatusChanged(),
                function() -- Line: 438; upvalues: Service (val), u407 (upval)
                    return Service:isWindowOpen(u407.IN_EXPERIENCE_SHOP_ID)
                end
            )
        end
    end

    a1:setState({chatVersion = TextChatService.ChatVersion})

    if not game:IsLoaded() then
        game.Loaded:Connect(function() -- Line: 452; upvalues: a1 (val), TextChatService (upval)
            a1:setState({chatVersion = TextChatService.ChatVersion})
        end)
    end

    if u344 then
        a1.disposeSwitchServerEffect = Signals.createEffect(function(a1_2)
            -- Line: 460
            -- upvalues: GetSwitchServerStore (upval), a1 (val)
            local v1 = GetSwitchServerStore(false)
            a1:setState({
                shouldEnableSwitchServer = v1.shouldEnableSwitchServer(a1_2),
                isConfirmationOpen = v1.isConfirmationOpen(a1_2),
            })
        end)
        a1.setConfirmationOpen = GetSwitchServerStore(false).setConfirmationOpen
    end
end

function v1.didMount(a1)
    -- Line: 471
    -- upvalues: FFlagExperienceAgeRatingBadge (val), u486 (ref), FFlagAddUILessMode (val)
    -- upvalues: FIntAddUILessModeVariant (val), Signals (val), VRService (val), isSpatial (val)
    -- upvalues: FFlagEnableFreeTrialTopBarChip (val), Enabled (val), Chrome (val), u261 (val), u434 (val), u407 (ref)
    -- upvalues: FFlagEnableConsoleExpControls (val)
    if FFlagExperienceAgeRatingBadge then
        if u486 then
            local u6 = u486:getShowTopBar()
            a1.ageRatingVisibilityConnection = u6:connect(
                function() -- Line: 475; upvalues: a1 (val), u6 (val)
                    a1.setAgeRatingControlsVisible(u6:get())
                end,
                true
            )
        end

        if FFlagAddUILessMode and FIntAddUILessModeVariant ~= 0 and a1.uiLessStore then
            a1.ageRatingVisibilityEffect = Signals.createEffect(function(a1_2) -- Line: 480; upvalues: a1 (val)
                if a1.uiLessStore.getUILessModeEnabled(a1_2) then
                    a1.setAgeRatingControlsVisible(a1.uiLessStore.getUIVisible(a1_2))
                end
            end)
        end

        a1.ageRatingSpatialConnection = (VRService:GetPropertyChangedSignal("VREnabled")):Connect(function()
            -- Line: 486
            -- upvalues: a1 (val), isSpatial (upval)
            a1:setState({ageRatingSpatial = isSpatial()})
        end)
    end

    if FFlagEnableFreeTrialTopBarChip then
        if u486 then
            local u35 = u486:getShowTopBar()
            a1.freeTrialShowTopBarConnection = u35:connect(
                function() -- Line: 493; upvalues: a1 (val), u35 (val)
                    a1.setFreeTrialShowTopBar(u35:get())
                end,
                true
            )
        end

        if FFlagAddUILessMode and FIntAddUILessModeVariant ~= 0 and a1.uiLessStore then
            a1.freeTrialUiVisibleEffect = Signals.createEffect(function(a1_2) -- Line: 498; upvalues: a1 (val)
                if a1.uiLessStore.getUILessModeEnabled(a1_2) then
                    a1.setFreeTrialUiVisible(a1.uiLessStore.getUIVisible(a1_2))
                    return
                end

                a1.setFreeTrialUiVisible(true)
            end)
        end
    end

    if Enabled() then
        local Service = require(Chrome.Service)
        a1.orderAlignmentConnection = (Service:orderAlignment()):connect(function()
            -- Line: 509
            -- upvalues: a1 (val), Service (val)
            a1:setState({unibarAlignment = Service:orderAlignment():get()})
        end)

        if u261 and not u434 then
            a1.shopIsActiveConnection = (Service:onIntegrationStatusChanged()):connect(function()
                -- Line: 516
                -- upvalues: a1 (val), Service (val), u407 (upval)
                a1:setState({shopGlobalIconIsActive = Service:isWindowOpen(u407.IN_EXPERIENCE_SHOP_ID)})
            end)
        end

        if FFlagEnableConsoleExpControls then
            if not isSpatial() then
                a1.GamepadConnector:connectToTopbar()
            end

            a1.vrEnabledConnection = (VRService:GetPropertyChangedSignal("VREnabled")):Connect(function()
                -- Line: 527
                -- upvalues: isSpatial (upval), a1 (val)
                if isSpatial() then
                    a1.GamepadConnector:disconnectFromTopbar()
                    return
                end

                a1.GamepadConnector:connectToTopbar()
            end)
        end
    end
end

function v1.willUnmount(a1)
    -- Line: 538
    -- upvalues: FFlagEnableFreeTrialTopBarChip (val), Enabled (val), FFlagEnableConsoleExpControls (val), u261 (val)
    -- upvalues: u434 (val), FFlagAddUILessMode (val), FIntAddUILessModeVariant (val), ContextActionService (val)
    -- upvalues: FFlagTopBarSignalizeMenuOpen (val), FFlagTopBarSignalizeKeepOutAreas (val), u344 (val)
    if a1.ageRatingVisibilityConnection then
        a1.ageRatingVisibilityConnection:disconnect()
    end

    if a1.ageRatingVisibilityEffect then
        a1.ageRatingVisibilityEffect()
    end

    if a1.ageRatingSpatialConnection then
        a1.ageRatingSpatialConnection:Disconnect()
    end

    if FFlagEnableFreeTrialTopBarChip then
        if a1.freeTrialShowTopBarConnection then
            a1.freeTrialShowTopBarConnection:disconnect()
        end

        if a1.freeTrialUiVisibleEffect then
            a1.freeTrialUiVisibleEffect()
        end
    end

    if Enabled() then
        if a1.orderAlignmentConnection then
            a1.orderAlignmentConnection:disconnect()

            a1.orderAlignmentConnection = nil
        end

        if FFlagEnableConsoleExpControls then
            if a1.vrEnabledConnection then
                a1.vrEnabledConnection:Disconnect()

                a1.vrEnabledConnection = nil
            end

            a1.GamepadConnector:disconnectFromTopbar()
        end
    end

    if a1.disposeUiScaleEffect then
        a1.disposeUiScaleEffect()
    end

    if u261 and not u434 then
        if Enabled() and a1.shopGlobalIconDisposeEffect then
            a1.shopGlobalIconDisposeEffect()
        end

        if a1.shopIsActiveConnection then
            a1.shopIsActiveConnection:disconnect()

            a1.shopIsActiveConnection = nil
        end

        if a1.shopGlobalIconCleanup then
            a1.shopGlobalIconCleanup()

            a1.shopGlobalIconCleanup = nil
        end
    end

    if FFlagAddUILessMode then
        if a1.uiLessStore then
            a1.uiLessStore.cleanup()
        end

        if FIntAddUILessModeVariant ~= 0 then
            a1.cleanupUILessTooltip()
            ContextActionService:UnbindCoreAction("ToggleUILess")
        end
    end

    if FFlagTopBarSignalizeMenuOpen then
        if a1.tiltMenuDisposeEffect then
            a1.tiltMenuDisposeEffect()
        end

        if a1.inspectMenuDisposeEffect then
            a1.inspectMenuDisposeEffect()
        end
    end

    if FFlagTopBarSignalizeKeepOutAreas and a1.keepOutAreasStore then
        a1.keepOutAreasStore.cleanup()
    end

    if u344 and a1.disposeSwitchServerEffect then
        a1.disposeSwitchServerEffect()
    end
end

function v1.render(a1) -- Line: 621; upvalues: withFoundationOrUIBloxStyle (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 622
            return {
                Theme = {
                    Overlay = {
                        Color = a1.Color.Common.Scrim.Color3,
                        Transparency = a1.Color.Common.Scrim.Transparency,
                    },
                    BackgroundOnHover = {
                        Color = a1.Color.State.Hover.Color3,
                        Transparency = a1.Color.State.Hover.Transparency,
                    },
                    BackgroundOnPress = {
                        Color = a1.Color.State.Press.Color3,
                        Transparency = a1.Color.State.Press.Transparency,
                    },
                },
                Tokens = {
                    Color = {
                        Extended = {White = {White_100 = a1.Color.Extended.White.White_100}},
                    },
                    Size = {
                        Size_100 = a1.Size.Size_100,
                        Size_200 = a1.Size.Size_200,
                        Size_300 = a1.Size.Size_300,
                    },
                    Radius = {Small = a1.Radius.Small},
                    FontSize = {FontSize_300 = a1.FontSize.FontSize_300},
                    Global = {
                        Color = {White = a1.Color.Extended.White.White_100},
                        Space_50 = a1.Size.Size_100,
                        Space_100 = a1.Size.Size_200,
                        Space_150 = a1.Size.Size_300,
                        FontSize_50 = a1.FontSize.FontSize_300,
                    },
                    Semantic = {Radius = {Small = a1.Radius.Small}},
                },
            }
        end,
        function(a1_2) -- Line: 673; upvalues: a1 (val)
            return a1:renderWithStyle(a1_2)
        end
    )
end

function v1:renderUnibarFrame(a2, a3)
    -- Line: 678
    -- upvalues: isInExperienceUIVREnabled (val), isSpatial (val), FFlagEnableConsoleExpControls (val)
    -- upvalues: FFlagExperienceAgeRatingBadge (val), React (val), MenuIconContext (val), u368 (ref)
    -- upvalues: FFlagAddTraversalBackButton (val), FFlagTopBarSignalizeKeepOutAreas (val), u434 (val), Roact (val)
    -- types: self: table, a2: boolean, a3: boolean
    local v1

    if isInExperienceUIVREnabled and isSpatial() then
        return nil
    end

    if not FFlagEnableConsoleExpControls and not FFlagExperienceAgeRatingBadge then
        local createElement = Roact.createElement
        local v2 = u368
        v1 = {layoutOrder = 1}
        local setKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then
            self.props.setKeepOutArea
        else
            self.keepOutAreasStore.setKeepOutArea
        v1.onAreaChanged = setKeepOutArea
        v1.onMinWidthChanged = if not u434 then
            function(a1) -- Line: 714; upvalues: self (val); types: a1: number
                self.setUnibarRightSidePosition(UDim2.new(0, a1, 0, 0))
            end
        else
            nil

        return createElement(v2, v1)
    end

    local createElement_2 = React.createElement
    local Provider = MenuIconContext.Provider
    v1 = {}
    v1.value = {menuIconRef = self.menuIconRef, replacesAgeRating = a3}
    local v3 = {}
    local createElement_3 = React.createElement
    local v4 = {layoutOrder = 1}
    local onAgeRatingUnibarAreaChanged = if not FFlagExperienceAgeRatingBadge then
        if not FFlagTopBarSignalizeKeepOutAreas then
            self.props.setKeepOutArea
        else
            self.keepOutAreasStore.setKeepOutArea
    else
        if FFlagAddTraversalBackButton then
            if not FFlagTopBarSignalizeKeepOutAreas then
                self.props.setKeepOutArea
            else
                self.keepOutAreasStore.setKeepOutArea
        else
            self.onAgeRatingUnibarAreaChanged
    v4.onAreaChanged = onAgeRatingUnibarAreaChanged
    v4.onMinWidthChanged = if not u434 then
        function(a1) -- Line: 699; upvalues: self (val); types: a1: number
            self.setUnibarRightSidePosition(UDim2.new(0, a1, 0, 0))
        end
    else
        nil
    v4.menuRef = if not a2 then nil else self.unibarMenuRef
    v3[1] = createElement_3(u368, v4)

    return createElement_2(Provider, v1, v3)
end

function v1:renderWithStyle(a2)
    -- Line: 721
    -- upvalues: Enabled (val), ExperienceAgeRatingPolicy (val), FFlagExperienceAgeRatingBadge (val), isSpatial (val)
    -- upvalues: Constants_2 (val), u434 (val), u261 (val), FFlagAppNavMyStatsTab (val), BuildModeLaunch (val)
    -- upvalues: VRService (val), u407 (ref), FFlagTopBarSignalizeMenuOpen (val), TenFootInterface (val), Roact (val)
    -- upvalues: FFlagEnableFreeTrialTopBarChip (val), VoiceStateContext (val), VRBottomUnibar (val), default (val)
    -- upvalues: isInExperienceUIVREnabled (val), MenuIcon (val), FFlagEnableConsoleExpControls (val)
    -- upvalues: FFlagTopBarSignalizeKeepOutAreas (val), SelectionCursorProvider (val)
    -- upvalues: FFlagEnablePlaytestModeUnibar (val), PlaytestModeThemeProvider (val), React (val), View (val)
    -- upvalues: ExperienceAgeRatingBadge (val), FFlagTopBarSignalizeScreenSize (val), Connection (val)
    -- upvalues: PlaytestModeTooltip (val), FFlagEnableTeamTestLua (val), UnpublishedPlaytestModeTooltip (val)
    -- upvalues: FFlagEnableUISelector (val), CoreGuiCommon (val), u524 (ref), FFlagAddMenuNavigationToggleDialog (ref)
    -- upvalues: u488 (ref), FFlagGamepadNavigationDialogABTest (val), GamepadNavigationDialog (val), u344 (val)
    -- upvalues: SwitchServerConfirmation (val), u253 (val), HeadsetDisconnectDialog (val), HeadsetMenu (val)
    -- upvalues: u380 (ref), HurtOverlay (val), isSideSheetEnabled (val), isNewTiltIconEnabled (val)
    -- upvalues: FFlagAddUILessMode (val), FIntAddUILessModeVariant (val), withLocalization (val), u368 (ref)
    -- upvalues: isNewInGameMenuEnabled (val), Interactable (val), RobloxGui (val), ControlState (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Image (val), u106 (val), ImageSetButton (val)
    -- upvalues: Songbird (val), u594 (ref), GetFFlagEnableCrossExpVoice (val), PartyMicBinder (val), u388 (ref)
    -- upvalues: FFlagAddTraversalBackButton (val), TraversalBackButton (val), u280 (ref)
    -- upvalues: FFlagEnableRestyleTopBar (val), FFlagUseUIOverlayForCloudPlay (val), RestyleTimer (val)
    -- upvalues: FFlagExperienceAgeRatingBadge (val), u609 (val), HealthBar (val), BuildPillMenuPortalHost (val)
    -- upvalues: ShopGlobalIcon (val), FFlagExperienceShopNewIconography (val), u417 (ref), FreeTrialChipHost (val)
    -- upvalues: FFlagResponsiveUnitsDeprecateTenFoot (val), ChatIcon (val), MoreMenu (val)
    local AbsoluteSize, GamepadConnector, MenuIconOpenScale, Right, ScreenSideOffsetTenFoot, TopBarHeightTenFoot,
        ageRatingSpatial, createElement_11, createElement_15, createElement_16, createElement_2, createElement_20,
        createElement_23, createElement_24, createElement_25, createElement_26, createElement_27, createElement_28,
        createElement_29, createElement_30, createElement_31, createElement_33, createElement_34, createElement_36,
        createElement_37, createElement_38, createElement_40, createElement_43, createElement_44, createElement_45,
        createElement_48, createElement_49, createElement_5, createElement_7, isEligible, menuIconRef, menuOpen,
        onAgeRatingControlsSizeChanged, removeKeepOutArea, removeKeepOutArea_2, setKeepOutArea, setKeepOutArea_2,
        setKeepOutArea_3, setKeepOutArea_4, setKeepOutArea_5, setKeepOutArea_6, setKeepOutArea_7, showGameAgeRating,
        showGameAgeRating_2, showGameAgeRating_3, tiltMenuOpen, u121, u160, u51, u56, u95, unibarMenuRef,
        unibarRightSidePosition, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19,
        v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37
    local dispatch = 0

    while true do
        if dispatch < 136 then
            if dispatch < 68 then
                if dispatch < 34 then
                    if dispatch < 17 then
                        if dispatch < 8 then
                            if dispatch < 4 then
                                if dispatch < 2 then
                                    if dispatch < 1 then
                                        v8 = Enabled()
                                        Right = Enum.HorizontalAlignment.Right
                                        dispatch = if self.state.unibarAlignment == nil then 2 else 1
                                    else
                                        Right = self.state.unibarAlignment
                                        dispatch = 2
                                    end
                                elseif dispatch < 3 then
                                    isEligible = ExperienceAgeRatingPolicy.isEligible
                                    showGameAgeRating = self.props.showGameAgeRating
                                    dispatch = if Right == Enum.HorizontalAlignment.Left then 4 else 3
                                else
                                    v37 = false
                                    dispatch = 5
                                end
                            elseif dispatch < 6 then
                                if dispatch < 5 then
                                    v37 = true
                                    dispatch = 5
                                else
                                    dispatch = if not FFlagExperienceAgeRatingBadge then 7 else 6
                                end
                            else
                                ageRatingSpatial = if dispatch < 7 then
                                    self.state.ageRatingSpatial
                                else
                                    isSpatial()
                                dispatch = 8
                            end
                        elseif dispatch < 12 then
                            if not (dispatch < 10) then
                                dispatch = if dispatch < 11 then
                                    if not u261 then 13 else 11
                                else
                                    if not self.state.shopGlobalIconEnabled then 13 else 12
                            elseif dispatch < 9 then
                                v29 = isEligible(showGameAgeRating, v8, v37, ageRatingSpatial)
                                ScreenSideOffsetTenFoot = Constants_2.ScreenSideOffset
                                    * self.state.UiScale
                                TopBarHeightTenFoot = Constants_2.TopBarHeight * self.state.UiScale
                                u51 = Constants_2.TopBarTopMargin * self.state.UiScale
                                u56 = Constants_2.TopBarPadding * self.state.UiScale
                                dispatch = if not v29 then 14 else 9
                            else
                                dispatch = if u434 then 14 else 10
                            end
                        elseif dispatch < 14 then
                            u95 = if dispatch < 13 then 0 else u56
                            dispatch = 25
                        elseif dispatch < 15 then
                            dispatch = if not FFlagAppNavMyStatsTab then 19 else 15
                        elseif dispatch < 16 then
                            v1 = BuildModeLaunch:hasBuildMode()
                            dispatch = if not v1 then 17 else 16
                        else
                            v1 = not VRService.VREnabled
                            dispatch = 17
                        end
                    elseif dispatch < 25 then
                        if dispatch < 21 then
                            if dispatch < 19 then
                                if dispatch < 18 then
                                    dispatch = if not v1 then 19 else 18
                                else
                                    u95 = ScreenSideOffsetTenFoot
                                    dispatch = 25
                                end
                            elseif dispatch < 20 then
                                dispatch = if not u434 then 21 else 20
                            else
                                u95 = u56
                                dispatch = 25
                            end
                        elseif dispatch < 23 then
                            dispatch = if dispatch < 22 then
                                if not u261 then 24 else 22
                            else
                                if not self.state.shopGlobalIconEnabled then 24 else 23
                        else
                            u95 = if dispatch < 24 then
                                2 * u407.UNIBAR_END_PADDING * self.state.UiScale
                            else
                                u56
                            dispatch = 25
                        end
                    elseif dispatch < 29 then
                        if dispatch < 27 then
                            if dispatch < 26 then
                                v1 = Constants_2.LegacyCloseMenuIconSize * self.state.UiScale
                                v2 = Constants_2.UnibarFrame.PaddingTop * self.state.UiScale
                                v3 = Constants_2.UnibarFrame.PaddingBottom
                                    * self.state.UiScale
                                u121 = Constants_2.UnibarFrame.PaddingLeft
                                    * self.state.UiScale
                                v4 = Constants_2.UnibarFrame.ExtendedSize * self.state.UiScale
                                dispatch = if not FFlagTopBarSignalizeMenuOpen then 27 else 26
                            else
                                tiltMenuOpen = self.tiltMenuOpen
                                dispatch = 28
                            end
                        elseif dispatch < 28 then
                            tiltMenuOpen = self.props.menuOpen
                            dispatch = 28
                        else
                            dispatch = if not TenFootInterface:IsEnabled() then 31 else 29
                        end
                    elseif dispatch < 31 then
                        if dispatch < 30 then
                            dispatch = if Enabled() then 31 else 30
                        else
                            ScreenSideOffsetTenFoot = Constants_2.ScreenSideOffsetTenFoot
                            TopBarHeightTenFoot = Constants_2.TopBarHeightTenFoot
                            dispatch = 31
                        end
                    elseif dispatch < 32 then
                        dispatch = if not FFlagTopBarSignalizeMenuOpen then 33 else 32
                    elseif dispatch < 33 then
                        u160 = Roact.joinBindings({self.tiltMenuOpen, self.inspectMenuOpen}):map(function(a1)
                            -- Line: 762
                            local v1 = a1[0] or a1[1]
                            return not v1
                        end)
                        dispatch = 36
                    else
                        menuOpen = self.props.menuOpen
                        dispatch = if menuOpen then 35 else 34
                    end
                elseif dispatch < 51 then
                    if dispatch < 42 then
                        if dispatch < 38 then
                            if dispatch < 36 then
                                if dispatch < 35 then
                                    menuOpen = self.props.inspectMenuOpen
                                    dispatch = 35
                                else
                                    u160 = not menuOpen
                                    dispatch = 36
                                end
                            elseif dispatch < 37 then
                                v5 = u160
                                dispatch = if not FFlagEnableFreeTrialTopBarChip then 40 else 37
                            else
                                v6 = Roact.joinBindings({
                                    showTopBar = self.freeTrialShowTopBar,
                                    uiVisible = self.freeTrialUiVisible,
                                }):map(function(a1) -- Line: 771
                                    return a1.showTopBar and a1.uiVisible
                                end)
                                dispatch = if not FFlagTopBarSignalizeMenuOpen then 39 else 38
                            end
                        elseif dispatch < 40 then
                            v5 = if dispatch < 39 then
                                Roact.joinBindings({menu = u160, controls = v6}):map(function(a1) -- Line: 778
                                    return a1.menu and a1.controls
                                end)
                            else
                                v6:map(function(a1) -- Line: 782; upvalues: u160 (val)
                                    return u160 and a1
                                end)
                            dispatch = 40
                        elseif dispatch < 41 then
                            v6 = UDim2.new(0, 0, 0, u51)
                            v7 = TopBarHeightTenFoot - u51
                            v9 = UDim2.new(0, ScreenSideOffsetTenFoot, 0, 0)
                            v10 = UDim2.new(1, -ScreenSideOffsetTenFoot, 0, 0)
                            v11 = UDim2.new(1, -ScreenSideOffsetTenFoot, 0, u51)
                            v12 = UDim2.new(0, 0, 0.5, 0)
                            v13 = Roact.createElement(
                                VoiceStateContext.Provider,
                                {},
                                {
                                    VRBottomBar = VoiceStateContext.withVoiceState(function(a1)
                                        -- Line: 796
                                        -- upvalues: Roact (upval), VRBottomUnibar (upval), default (upval)
                                        -- upvalues: isInExperienceUIVREnabled (upval), self (val)
                                        return Roact.createElement(
                                            VRBottomUnibar,
                                            {
                                                voiceChatServiceManager = default,
                                                voiceEnabled = a1.voiceEnabled,
                                                voiceState = a1.voiceState,
                                                showBadgeOver12 = if not isInExperienceUIVREnabled then
                                                    nil
                                                else
                                                    self.props.showGameAgeRating,
                                            }
                                        )
                                    end),
                                }
                            )
                            createElement_2 = Roact.createElement
                            v15 = MenuIcon
                            v16 = {layoutOrder = 1}
                            dispatch = if not FFlagTopBarSignalizeMenuOpen then 42 else 41
                        else
                            MenuIconOpenScale = nil
                            dispatch = 45
                        end
                    elseif dispatch < 46 then
                        if dispatch < 44 then
                            if dispatch < 43 then
                                dispatch = if not self.props.menuOpen then 44 else 43
                            else
                                MenuIconOpenScale = Constants_2.MenuIconOpenScale
                                dispatch = 45
                            end
                        elseif dispatch < 45 then
                            MenuIconOpenScale = 1
                            dispatch = 45
                        else
                            v16.iconScale = MenuIconOpenScale
                            showGameAgeRating_2 = self.props.showGameAgeRating
                            dispatch = if not showGameAgeRating_2 then 47 else 46
                        end
                    elseif dispatch < 48 then
                        if dispatch < 47 then
                            showGameAgeRating_2 = not v29
                            dispatch = 47
                        else
                            v16.showBadgeOver12 = showGameAgeRating_2
                            dispatch = if not v8 then 50 else 48
                        end
                    elseif dispatch < 49 then
                        dispatch = if not FFlagEnableConsoleExpControls then 50 else 49
                    else
                        menuIconRef = if dispatch < 50 then self.menuIconRef else nil
                        dispatch = 51
                    end
                elseif dispatch < 59 then
                    if dispatch < 55 then
                        if dispatch < 53 then
                            if dispatch < 52 then
                                v16.menuIconRef = menuIconRef
                                dispatch = if not v8 then 54 else 52
                            else
                                dispatch = if not FFlagEnableConsoleExpControls then 54 else 53
                            end
                        else
                            unibarMenuRef = if dispatch < 54 then self.unibarMenuRef else nil
                            dispatch = 55
                        end
                    elseif dispatch < 57 then
                        if dispatch < 56 then
                            v16.unibarMenuRef = unibarMenuRef
                            dispatch = if not FFlagTopBarSignalizeKeepOutAreas then 57 else 56
                        else
                            setKeepOutArea = self.keepOutAreasStore.setKeepOutArea
                            dispatch = 58
                        end
                    elseif dispatch < 58 then
                        setKeepOutArea = nil
                        dispatch = 58
                    else
                        v16.onAreaChanged = setKeepOutArea
                        v14 = createElement_2(v15, v16)
                        v14 = Roact.createElement(
                            SelectionCursorProvider,
                            {},
                            {Icon = v14}
                        )
                        dispatch = if not FFlagEnablePlaytestModeUnibar then 60 else 59
                    end
                elseif dispatch < 63 then
                    if dispatch < 61 then
                        if dispatch < 60 then
                            v14 = Roact.createElement(
                                PlaytestModeThemeProvider,
                                nil,
                                {MenuIcon = v14}
                            )
                            dispatch = 60
                        else
                            v15 = true
                            dispatch = if not isInExperienceUIVREnabled then 62 else 61
                        end
                    elseif dispatch < 62 then
                        v15 = not isSpatial()
                        dispatch = 62
                    else
                        dispatch = if not v29 then 67 else 63
                    end
                elseif dispatch < 65 then
                    if dispatch < 64 then
                        createElement_5 = React.createElement
                        v17 = View
                        v18 = {
                            tag = "row align-y-center auto-x",
                            LayoutOrder = 3,
                            Size = UDim2.fromOffset(0, Constants_2.TopBarButtonHeight * self.state.UiScale),
                        }
                        dispatch = if not u434 then 65 else 64
                    else
                        v19 = {
                            left = self.ageRatingControlsVisible:map(function(a1) -- Line: 839; upvalues: u56 (val)
                                return UDim.new(0, if not a1 then 0 else u56)
                            end),
                        }
                        dispatch = 66
                    end
                elseif dispatch < 66 then
                    v19 = nil
                    dispatch = 66
                else
                    if dispatch < 67 then
                        v18.padding = v19
                        v18.ref = self.onAgeRatingAreaChanged
                        v18.onAbsoluteSizeChanged = self.onAgeRatingAreaChanged
                        v18.onAbsolutePositionChanged = self.onAgeRatingAreaChanged
                        v16 = createElement_5(
                            v17,
                            v18,
                            {
                                Badge = React.createElement(
                                    ExperienceAgeRatingBadge,
                                    {universeId = tostring(game.GameId)}
                                ),
                            }
                        )
                    else
                        v16 = nil
                    end

                    dispatch = 68
                end
            elseif dispatch < 102 then
                if dispatch < 85 then
                    if dispatch < 76 then
                        if dispatch < 72 then
                            if dispatch < 70 then
                                if dispatch < 69 then
                                    createElement_7 = Roact.createElement
                                    v18 = "ScreenGui"
                                    v19 = {
                                        IgnoreGuiInset = true,
                                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                                        AutoLocalize = false,
                                        DisplayOrder = 6,
                                    }
                                    AbsoluteSize = Roact.Change.AbsoluteSize
                                    dispatch = if not FFlagTopBarSignalizeScreenSize then 70 else 69
                                else
                                    v21 = nil
                                    dispatch = 71
                                end
                            elseif dispatch < 71 then
                                function v21(a1) -- Line: 862; upvalues: self (val)
                                    self.props.setScreenSize(a1.AbsoluteSize)
                                end

                                dispatch = 71
                            else
                                v19[AbsoluteSize] = v21
                                v20 = {Connection = Roact.createElement(Connection)}
                                dispatch = if not FFlagEnablePlaytestModeUnibar then 73 else 72
                            end
                        elseif dispatch < 74 then
                            v21 = if dispatch < 73 then
                                Roact.createElement(
                                    PlaytestModeTooltip,
                                    {anchorRef = self.unibarMenuRef}
                                )
                            else
                                nil
                            dispatch = 74
                        elseif dispatch < 75 then
                            v20.PlaytestTooltip = v21
                            dispatch = if not FFlagEnableTeamTestLua then 76 else 75
                        else
                            v21 = Roact.createElement(
                                UnpublishedPlaytestModeTooltip,
                                {anchorRef = self.unibarMenuRef, isVisible = u160}
                            )
                            dispatch = 77
                        end
                    elseif dispatch < 80 then
                        if dispatch < 78 then
                            if dispatch < 77 then
                                v21 = nil
                                dispatch = 77
                            else
                                v20.UnpublishedPlaytestTooltip = v21
                                dispatch = if not FFlagEnableUISelector then 79 else 78
                            end
                        else
                            v21 = if dispatch < 79 then
                                React.createElement(CoreGuiCommon.Components.InExperienceUiSelector)
                            else
                                nil
                            dispatch = 80
                        end
                    elseif dispatch < 82 then
                        if dispatch < 81 then
                            v20.InExperienceUiSelector = v21
                            dispatch = if FFlagEnableConsoleExpControls then 82 else 81
                        else
                            v21 = Roact.createElement(
                                u524,
                                {chatVersion = self.state.chatVersion}
                            )
                            dispatch = 83
                        end
                    elseif dispatch < 83 then
                        v21 = nil
                        dispatch = 83
                    elseif dispatch < 84 then
                        v20.GamepadMenu = v21
                        dispatch = if not v8 then 90 else 84
                    else
                        dispatch = if not FFlagAddMenuNavigationToggleDialog then 90 else 85
                    end
                elseif dispatch < 93 then
                    if dispatch < 89 then
                        if dispatch < 87 then
                            if dispatch < 86 then
                                dispatch = if not FFlagEnableConsoleExpControls then 90 else 86
                            else
                                createElement_11 = Roact.createElement
                                v22 = u488
                                v23 = {Position = UDim2.fromScale(0.5, 0.1)}
                                dispatch = if not FFlagEnableConsoleExpControls then 88 else 87
                            end
                        else
                            GamepadConnector = if dispatch < 88 then self.GamepadConnector else nil
                            dispatch = 89
                        end
                    elseif dispatch < 91 then
                        if dispatch < 90 then
                            v23.GamepadConnector = GamepadConnector
                            v21 = createElement_11(v22, v23)
                        else
                            v21 = nil
                        end

                        dispatch = 91
                    elseif dispatch < 92 then
                        v20.MenuNavigationToggleDialog = v21
                        dispatch = if not FFlagGamepadNavigationDialogABTest then 93 else 92
                    else
                        v21 = Roact.createElement(GamepadNavigationDialog)
                        dispatch = 94
                    end
                elseif dispatch < 97 then
                    if not (dispatch < 95) then
                        dispatch = if dispatch < 96 then
                            if not self.state.shouldEnableSwitchServer then 98 else 96
                        else
                            if not self.state.isConfirmationOpen then 98 else 97
                    elseif dispatch < 94 then
                        v21 = nil
                        dispatch = 94
                    else
                        v20.GamepadNavigationDialog = v21
                        dispatch = if not u344 then 98 else 95
                    end
                elseif dispatch < 99 then
                    v21 = if dispatch < 98 then
                        React.createElement(
                            SwitchServerConfirmation,
                            {setSwitchServerConfirmationOpen = self.setConfirmationOpen}
                        )
                    else
                        nil
                    dispatch = 99
                elseif dispatch < 100 then
                    v20.SwitchServerConfirmation = v21
                    dispatch = if not u253 then 101 else 100
                else
                    v21 = if dispatch < 101 then
                        Roact.createElement(HeadsetDisconnectDialog)
                    else
                        Roact.createElement(HeadsetMenu)
                    dispatch = 102
                end
            elseif dispatch < 119 then
                if dispatch < 110 then
                    if dispatch < 106 then
                        if dispatch < 104 then
                            if dispatch < 103 then
                                v20.HeadsetMenu = v21
                                dispatch = if not VRService.VREnabled then 104 else 103
                            else
                                v21 = v13
                                dispatch = if v21 then 105 else 104
                            end
                        elseif dispatch < 105 then
                            v21 = nil
                            dispatch = 105
                        else
                            v20.VRBottomBar = v21
                            dispatch = if FFlagTopBarSignalizeKeepOutAreas then 108 else 106
                        end
                    elseif dispatch < 108 then
                        if dispatch < 107 then
                            dispatch = if not u380 then 108 else 107
                        else
                            v21 = Roact.createElement(u380)
                            dispatch = 109
                        end
                    elseif dispatch < 109 then
                        v21 = nil
                        dispatch = 109
                    else
                        v20.KeepOutAreasHandler = v21
                        v20.FullScreenFrame = Roact.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.new(1, 0, 1, 0),
                                Visible = u160,
                            },
                            {HurtOverlay = Roact.createElement(HurtOverlay)}
                        )
                        dispatch = if isSideSheetEnabled then 113 else 110
                    end
                elseif dispatch < 114 then
                    if dispatch < 112 then
                        dispatch = if dispatch < 111 then
                            if not v15 then 113 else 111
                        else
                            if not isNewTiltIconEnabled() then 113 else 112
                    else
                        v21 = if dispatch < 113 then
                            Roact.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    Position = UDim2.new(0, ScreenSideOffsetTenFoot, 0, u51),
                                    Size = UDim2.new(1, 0, 0, v7),
                                },
                                {MenuIcon = v14}
                            )
                        else
                            nil
                        dispatch = 114
                    end
                elseif dispatch < 116 then
                    if dispatch < 115 then
                        v20.MenuIconHolder = v21
                        dispatch = if not FFlagAddUILessMode then 117 else 115
                    else
                        dispatch = if FIntAddUILessModeVariant == 0 then 117 else 116
                    end
                elseif dispatch < 117 then
                    v21 = withLocalization({
                        uiLessTooltipTitle = Constants_2.LocalizedKeys.UILessTooltipTitle,
                        uiLessTooltipDescription = Constants_2.LocalizedKeys.UILessTooltipDescription,
                    })(function(a1)
                        -- Line: 934
                        -- upvalues: Roact (upval), a2 (val), ScreenSideOffsetTenFoot (ref), u51 (val), self (val)
                        local createElement = Roact.createElement
                        local v1 = {
                            BackgroundColor3 = a2.Tokens.Color.Extended.White.White_100.Color3,
                            BorderSizePixel = 0,
                            Position = UDim2.new(0, ScreenSideOffsetTenFoot, 0, u51),
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BackgroundTransparency = self.uiLessTooltipTransparency,
                            Visible = self.uiLessTooltipVisible,
                            ZIndex = 10000,
                        }
                        v1[Roact.Ref] = self.uiLessTooltip

                        return createElement(
                            "Frame",
                            v1,
                            {
                                Padding = Roact.createElement(
                                    "UIPadding",
                                    {
                                        PaddingTop = UDim.new(0, a2.Tokens.Size.Size_200),
                                        PaddingBottom = UDim.new(0, a2.Tokens.Size.Size_200),
                                        PaddingLeft = UDim.new(0, a2.Tokens.Size.Size_300),
                                        PaddingRight = UDim.new(0, a2.Tokens.Size.Size_300),
                                    }
                                ),
                                Corner = Roact.createElement(
                                    "UICorner",
                                    {
                                        CornerRadius = UDim.new(0, a2.Tokens.Radius.Small),
                                    }
                                ),
                                VerticalLayout = Roact.createElement(
                                    "UIListLayout",
                                    {
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        FillDirection = Enum.FillDirection.Vertical,
                                        Padding = UDim.new(0, a2.Tokens.Size.Size_100),
                                    }
                                ),
                                Title = Roact.createElement(
                                    "TextLabel",
                                    {
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        LayoutOrder = 1,
                                        Text = a1.uiLessTooltipTitle,
                                        TextSize = a2.Tokens.FontSize.FontSize_300,
                                        TextTransparency = self.uiLessTooltipTransparency,
                                        Font = Enum.Font.BuilderSansBold,
                                        AutomaticSize = Enum.AutomaticSize.XY,
                                    }
                                ),
                                Description = Roact.createElement(
                                    "TextLabel",
                                    {
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        LayoutOrder = 2,
                                        Text = a1.uiLessTooltipDescription,
                                        TextSize = a2.Tokens.FontSize.FontSize_300,
                                        TextTransparency = self.uiLessTooltipTransparency,
                                        Font = Enum.Font.BuilderSans,
                                        AutomaticSize = Enum.AutomaticSize.XY,
                                    }
                                ),
                            }
                        )
                    end)
                    dispatch = 118
                elseif dispatch < 118 then
                    v21 = nil
                    dispatch = 118
                else
                    v20.UILessTooltip = v21
                    v21 = not u368
                    dispatch = if not v21 then 139 else 119
                end
            elseif dispatch < 127 then
                if dispatch < 123 then
                    if dispatch < 121 then
                        if dispatch < 120 then
                            v21 = not isNewInGameMenuEnabled()
                            dispatch = if not v21 then 139 else 120
                        else
                            createElement_15 = Roact.createElement
                            v22 = "Frame"
                            v23 = {
                                BackgroundTransparency = 1,
                                Position = UDim2.new(0, ScreenSideOffsetTenFoot, 0, 0),
                                Size = UDim2.new(1, 0, 0, TopBarHeightTenFoot),
                                Visible = tiltMenuOpen,
                            }
                            v24 = {}
                            dispatch = if not u368 then 131 else 121
                        end
                    elseif dispatch < 122 then
                        createElement_16 = Roact.createElement
                        v26 = Interactable
                        v27 = {
                            onStateChanged = self.onCloseBtnStateChange,
                            Visible = not TenFootInterface:IsEnabled(),
                            BackgroundTransparency = a2.Theme.Overlay.Transparency,
                            Position = v12,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Size = UDim2.new(0, v1, 0, v1),
                            BackgroundColor3 = a2.Theme.Overlay.Color,
                        }

                        v27[Roact.Event.Activated] = function() -- Line: 998; upvalues: RobloxGui (upval)
                            require(RobloxGui.Modules.Settings.SettingsHub):ToggleVisibility()
                        end

                        v28 = {}
                        dispatch = if not v8 then 123 else 122
                    else
                        v30 = Roact.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(1, 0)}
                        )
                        dispatch = if v30 then 124 else 123
                    end
                elseif dispatch < 125 then
                    if dispatch < 124 then
                        v30 = nil
                        dispatch = 124
                    else
                        v28.UICorner = v30
                        v28.Line1 = Roact.createElement(
                            "Frame",
                            {
                                Name = "TopLine",
                                BorderSizePixel = 0,
                                Rotation = 45,
                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                AnchorPoint = Vector2.new(0.5, 0),
                                Size = UDim2.new(0, 16, 0, 2),
                                BackgroundColor3 = Color3.new(1, 1, 1),
                            }
                        )
                        v28.Line2 = Roact.createElement(
                            "Frame",
                            {
                                Name = "BottomLine",
                                BorderSizePixel = 0,
                                Rotation = -45,
                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                AnchorPoint = Vector2.new(0.5, 0),
                                Size = UDim2.new(0, 16, 0, 2),
                                BackgroundColor3 = Color3.new(1, 1, 1),
                            }
                        )
                        dispatch = if v8 then 129 else 125
                    end
                elseif dispatch < 126 then
                    createElement_20 = Roact.createElement
                    v31 = "Frame"
                    v32 = {
                        ZIndex = 2,
                        BackgroundTransparency = self.closeButtonState:map(function(a1) -- Line: 1028; upvalues: ControlState (upval), a2 (val)
                            if a1 == ControlState.Pressed then
                                return a2.Theme.BackgroundOnPress.Transparency
                            end

                            if a1 == ControlState.Hover then
                                return a2.Theme.BackgroundOnHover.Transparency
                            end

                            return 1
                        end),
                    }
                    v32.BackgroundColor3 = self.closeButtonState:map(function(a1)
                        -- Line: 1037
                        -- upvalues: ControlState (upval), a2 (val)
                        if a1 == ControlState.Pressed then
                            return a2.Theme.BackgroundOnPress.Color
                        end

                        if a1 == ControlState.Hover then
                            return a2.Theme.BackgroundOnHover.Color
                        end

                        return Color3.new(1, 1, 1)
                    end)
                    v32.Size = UDim2.fromScale(1, 1)
                    v33 = {}
                    dispatch = if not v8 then 127 else 126
                else
                    v34 = Roact.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    )
                    dispatch = if v34 then 128 else 127
                end
            elseif dispatch < 131 then
                if dispatch < 129 then
                    if dispatch < 128 then
                        v34 = nil
                        dispatch = 128
                    else
                        v33.UICorner = v34
                        v30 = createElement_20(v31, v32, v33)
                        dispatch = if v30 then 130 else 129
                    end
                elseif dispatch < 130 then
                    v30 = nil
                    dispatch = 130
                else
                    v28.StateOverlayRound = v30
                    v25 = createElement_16(v26, v27, v28)
                    dispatch = if v25 then 132 else 131
                end
            elseif dispatch < 133 then
                if dispatch < 132 then
                    v25 = nil
                    dispatch = 132
                else
                    v24.CloseMenuButtonRound = v25
                    dispatch = if u368 then 137 else 133
                end
            elseif dispatch < 134 then
                dispatch = if not FFlagCoreUiMigrateUIBloxToFoundation then 135 else 134
            else
                if dispatch < 135 then
                    v25 = Roact.createElement(
                        Image,
                        {
                            Visible = not TenFootInterface:IsEnabled(),
                            Position = v12,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Size = UDim2.new(0, v1, 0, v1),
                            Image = u106,
                            onActivated = function() -- Line: 1062; upvalues: RobloxGui (upval)
                                require(RobloxGui.Modules.Settings.SettingsHub):ToggleVisibility()
                            end,
                        }
                    )
                else
                    createElement_23 = Roact.createElement
                    v27 = {
                        Visible = not TenFootInterface:IsEnabled(),
                        BackgroundTransparency = 1,
                        Position = v12,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Size = UDim2.new(0, v1, 0, v1),
                        Image = u106,
                    }

                    v27[Roact.Event.Activated] = function() -- Line: 1074; upvalues: RobloxGui (upval)
                        require(RobloxGui.Modules.Settings.SettingsHub):ToggleVisibility()
                    end

                    v25 = createElement_23(ImageSetButton, v27)
                end

                dispatch = 136
            end
        elseif dispatch < 204 then
            if dispatch < 170 then
                if dispatch < 153 then
                    if dispatch < 144 then
                        if dispatch < 140 then
                            if dispatch < 138 then
                                if dispatch < 137 then
                                    dispatch = if v25 then 138 else 137
                                else
                                    v25 = nil
                                    dispatch = 138
                                end
                            elseif dispatch < 139 then
                                v24.CloseMenuButton = v25
                                v21 = createElement_15(v22, v23, v24)
                                dispatch = 139
                            else
                                v20.LegacyCloseMenu = v21
                                v20.SongbirdDebugAudio = Roact.createElement(Songbird.DebugAudioEmitters)
                                dispatch = if not u368 then 236 else 140
                            end
                        elseif dispatch < 142 then
                            if dispatch < 141 then
                                dispatch = if Right ~= Enum.HorizontalAlignment.Left then 236 else 141
                            else
                                createElement_24 = Roact.createElement
                                v22 = "Frame"
                                v23 = {
                                    BackgroundTransparency = 1,
                                    Size = UDim2.new(1, 0, 0, v7),
                                    Position = v11,
                                    AnchorPoint = Vector2.new(1, 0),
                                }
                                v24 = {}
                                dispatch = if not v8 then 144 else 142
                            end
                        elseif dispatch < 143 then
                            dispatch = if not u594 then 144 else 143
                        else
                            v25 = Roact.createElement(u594)
                            dispatch = 145
                        end
                    elseif dispatch < 148 then
                        if dispatch < 146 then
                            if dispatch < 145 then
                                v25 = nil
                                dispatch = 145
                            else
                                v24.JoinVoiceBinder = v25
                                dispatch = if not v8 then 148 else 146
                            end
                        elseif dispatch < 147 then
                            dispatch = if not GetFFlagEnableCrossExpVoice() then 148 else 147
                        else
                            v25 = Roact.createElement(PartyMicBinder)
                            dispatch = 149
                        end
                    elseif dispatch < 150 then
                        if dispatch < 149 then
                            v25 = nil
                            dispatch = 149
                        else
                            v24.PartyMicBinder = v25
                            dispatch = if not u388 then 151 else 150
                        end
                    elseif dispatch < 151 then
                        v25 = Roact.createElement(u388)
                        dispatch = 152
                    elseif dispatch < 152 then
                        v25 = nil
                        dispatch = 152
                    else
                        v24.ChromeAnalytics = v25
                        createElement_25 = Roact.createElement
                        v27 = {
                            PaddingTop = UDim.new(0, v2),
                            PaddingBottom = UDim.new(0, v3),
                        }
                        dispatch = if not v29 then 154 else 153
                    end
                elseif dispatch < 161 then
                    if dispatch < 157 then
                        if dispatch < 155 then
                            v28 = if dispatch < 154 then
                                self.ageRatingControlsVisible:map(function(a1)
                                    -- Line: 1103
                                    -- upvalues: u121 (val), ScreenSideOffsetTenFoot (ref)
                                    return UDim.new(0, if not a1 then 2 * ScreenSideOffsetTenFoot else u121)
                                end)
                            else
                                UDim.new(0, u121)
                            dispatch = 155
                        elseif dispatch < 156 then
                            v27.PaddingLeft = v28
                            v24.Padding = createElement_25("UIPadding", v27)
                            v25 = FFlagAddTraversalBackButton
                            dispatch = if not v25 then 185 else 156
                        else
                            dispatch = if not u434 then 176 else 157
                        end
                    elseif dispatch < 159 then
                        if dispatch < 158 then
                            createElement_26 = React.createElement
                            v26 = View
                            v27 = {tag = "row auto-xy"}
                            v28 = {}
                            createElement_27 = React.createElement
                            v31 = View
                            v32 = {tag = "row gap-xsmall auto-xy", LayoutOrder = 1}
                            v33 = {}
                            dispatch = if not FFlagAddTraversalBackButton then 161 else 158
                        else
                            dispatch = if not isInExperienceUIVREnabled then 160 else 159
                        end
                    elseif dispatch < 160 then
                        dispatch = if isSpatial() then 161 else 160
                    else
                        v34 = React.createElement(TraversalBackButton)
                        dispatch = 162
                    end
                elseif dispatch < 165 then
                    if dispatch < 163 then
                        if dispatch < 162 then
                            v34 = nil
                            dispatch = 162
                        else
                            v33.TraversalBackButton = v34
                            v33.UnibarFrame = self:renderUnibarFrame(v8, v29)
                            v28.PaddedControlRow = createElement_27(v31, v32, v33)
                            createElement_28 = React.createElement
                            v31 = u280
                            v32 = {
                                layoutOrder = 2,
                                buttonSize = Constants_2.TopBarButtonHeight * self.state.UiScale,
                                leftGap = u56,
                            }
                            dispatch = if not FFlagTopBarSignalizeKeepOutAreas then 164 else 163
                        end
                    else
                        setKeepOutArea_2 = if dispatch < 164 then
                            self.keepOutAreasStore.setKeepOutArea
                        else
                            self.props.setKeepOutArea
                        dispatch = 165
                    end
                elseif dispatch < 167 then
                    if dispatch < 166 then
                        v32.onAreaChanged = setKeepOutArea_2
                        v28.ShopIcon = createElement_28(v31, v32)
                        v28.AgeRating = v16
                        dispatch = if not FFlagEnableRestyleTopBar then 174 else 166
                    else
                        dispatch = if not FFlagUseUIOverlayForCloudPlay then 174 else 167
                    end
                elseif dispatch < 168 then
                    createElement_29 = React.createElement
                    v31 = View
                    v32 = {tag = "auto-xy", LayoutOrder = 4, padding = {left = UDim.new(0, u56)}}
                    v33 = {}
                    createElement_30 = React.createElement
                    v35 = RestyleTimer
                    v36 = {
                        followsUILessMode = true,
                        buttonSize = Constants_2.TopBarButtonHeight * self.state.UiScale,
                    }
                    dispatch = if not FFlagTopBarSignalizeKeepOutAreas then 169 else 168
                else
                    setKeepOutArea_3 = if dispatch < 169 then
                        self.keepOutAreasStore.setKeepOutArea
                    else
                        self.props.setKeepOutArea
                    dispatch = 170
                end
            elseif dispatch < 187 then
                if dispatch < 178 then
                    if dispatch < 174 then
                        if dispatch < 172 then
                            if dispatch < 171 then
                                v36.onAreaChanged = setKeepOutArea_3
                                dispatch = if not FFlagTopBarSignalizeKeepOutAreas then 172 else 171
                            else
                                removeKeepOutArea = self.keepOutAreasStore.removeKeepOutArea
                                dispatch = 173
                            end
                        elseif dispatch < 173 then
                            removeKeepOutArea = self.props.removeKeepOutArea
                            dispatch = 173
                        else
                            v36.onAreaRemoved = removeKeepOutArea
                            v33.Timer = createElement_30(v35, v36)
                            v30 = createElement_29(v31, v32, v33)
                            dispatch = 175
                        end
                    elseif dispatch < 176 then
                        if dispatch < 175 then
                            v30 = nil
                            dispatch = 175
                        else
                            v28.RestyleTimer = v30
                            v25 = createElement_26(v26, v27, v28)
                            dispatch = 185
                        end
                    elseif dispatch < 177 then
                        createElement_31 = React.createElement
                        v26 = View
                        v27 = {tag = "row gap-xsmall auto-xy"}
                        dispatch = if not FFlagExperienceAgeRatingBadge then 178 else 177
                    else
                        onAgeRatingControlsSizeChanged = self.onAgeRatingControlsSizeChanged
                        dispatch = 179
                    end
                elseif dispatch < 182 then
                    if not (dispatch < 180) then
                        dispatch = if dispatch < 181 then
                            if not isInExperienceUIVREnabled then 182 else 181
                        else
                            if isSpatial() then 183 else 182
                    elseif dispatch < 179 then
                        onAgeRatingControlsSizeChanged = nil
                        dispatch = 179
                    else
                        v27.onAbsoluteSizeChanged = onAgeRatingControlsSizeChanged
                        v28 = {}
                        dispatch = if not FFlagAddTraversalBackButton then 183 else 180
                    end
                elseif dispatch < 184 then
                    v30 = if dispatch < 183 then React.createElement(TraversalBackButton) else nil
                    dispatch = 184
                elseif dispatch < 185 then
                    v28.TraversalBackButton = v30
                    v28.UnibarFrame = self:renderUnibarFrame(v8, v29)
                    v25 = createElement_31(v26, v27, v28)
                    dispatch = 185
                elseif dispatch < 186 then
                    v24.TopBarLeftContainer = v25
                    dispatch = if FFlagAddTraversalBackButton then 187 else 186
                else
                    v25 = self:renderUnibarFrame(v8, v29)
                    dispatch = 188
                end
            elseif dispatch < 195 then
                if dispatch < 191 then
                    if dispatch < 189 then
                        if dispatch < 188 then
                            v25 = nil
                            dispatch = 188
                        else
                            v24.Unibar = v25
                            dispatch = if not u609 then 190 else 189
                        end
                    else
                        v25 = if dispatch < 190 then Roact.createElement(
                            HealthBar,
                            {}
                        ) else nil
                        dispatch = 191
                    end
                elseif dispatch < 193 then
                    if dispatch < 192 then
                        v24.HealthBar = v25
                        dispatch = if not FFlagAppNavMyStatsTab then 196 else 192
                    else
                        v26 = BuildModeLaunch:hasBuildMode()
                        dispatch = if not v26 then 194 else 193
                    end
                elseif dispatch < 194 then
                    v26 = not VRService.VREnabled
                    dispatch = 194
                else
                    dispatch = if not v26 then 196 else 195
                end
            elseif dispatch < 199 then
                if dispatch < 197 then
                    v25 = if dispatch < 196 then
                        React.createElement(
                            BuildPillMenuPortalHost,
                            {
                                position = UDim2.new(1, 0, 0, 0),
                                anchorPoint = Vector2.new(1, 0),
                            }
                        )
                    else
                        nil
                    dispatch = 197
                elseif dispatch < 198 then
                    v24.AssistantBuildPillMenu = v25
                    createElement_33 = Roact.createElement
                    v26 = "Frame"
                    v27 = {BackgroundTransparency = 1}
                    dispatch = if not v29 then 200 else 198
                else
                    dispatch = if u434 then 200 else 199
                end
            elseif dispatch < 201 then
                unibarRightSidePosition = if dispatch < 200 then
                    (Roact.joinBindings({
                        width = self.ageRatingControlsWidth,
                        visible = self.ageRatingControlsVisible,
                    })):map(function(a1) -- Line: 1187; upvalues: FFlagAddTraversalBackButton (upval)
                        return UDim2.fromOffset(if FFlagAddTraversalBackButton then a1.width else if not a1.visible then 0 else a1.width, 0)
                    end)
                else
                    self.unibarRightSidePosition
                dispatch = 201
            elseif dispatch < 202 then
                v27.Position = unibarRightSidePosition
                v27.Size = UDim2.new(1, 0, 1, 0)
                v28 = {}
                createElement_34 = Roact.createElement
                v31 = "UIPadding"
                v32 = {}
                dispatch = if not v29 then 204 else 202
            elseif dispatch < 203 then
                dispatch = if u434 then 204 else 203
            else
                v33 = (Roact.joinBindings({
                    visible = self.ageRatingControlsVisible,
                    width = self.ageRatingControlsWidth,
                })):map(function(a1) -- Line: 1198; upvalues: FFlagAddTraversalBackButton (upval), u95 (val)
                    return UDim.new(0, if not a1.visible and (not FFlagAddTraversalBackButton or not (0 < a1.width)) then 0 else u95)
                end)
                dispatch = 205
            end
        elseif dispatch < 238 then
            if dispatch < 221 then
                if dispatch < 212 then
                    if dispatch < 208 then
                        if not (dispatch < 206) then
                            dispatch = if dispatch < 207 then
                                if not u261 then 217 else 207
                            else
                                if not self.state.shopGlobalIconEnabled then 217 else 208
                        elseif dispatch < 205 then
                            v33 = UDim.new(0, u95)
                            dispatch = 205
                        else
                            v32.PaddingLeft = v33
                            v28.Padding = createElement_34(v31, v32)
                            v28.Layout = Roact.createElement(
                                "UIListLayout",
                                {
                                    Padding = UDim.new(0, u56),
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                    VerticalAlignment = Enum.VerticalAlignment.Top,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                }
                            )
                            dispatch = if u434 then 217 else 206
                        end
                    elseif dispatch < 210 then
                        if dispatch < 209 then
                            createElement_36 = Roact.createElement
                            v31 = ShopGlobalIcon
                            v32 = {
                                layoutOrder = 1,
                                buttonSize = Constants_2.TopBarButtonHeight * self.state.UiScale,
                                leftGap = u56,
                                showStatusIndicator = self.state.shopGlobalStatusIndicatorEnabled,
                                onActivated = self.onShopGlobalIconActivated,
                            }
                            dispatch = if not FFlagTopBarSignalizeKeepOutAreas then 210 else 209
                        else
                            setKeepOutArea_4 = self.keepOutAreasStore.setKeepOutArea
                            dispatch = 211
                        end
                    elseif dispatch < 211 then
                        setKeepOutArea_4 = self.props.setKeepOutArea
                        dispatch = 211
                    else
                        v32.onAreaChanged = setKeepOutArea_4
                        v32.isActive = self.state.shopGlobalIconIsActive
                        dispatch = if FFlagExperienceShopNewIconography then 215 else 212
                    end
                elseif dispatch < 216 then
                    if dispatch < 214 then
                        dispatch = if dispatch < 213 then
                            if not u417 then 215 else 213
                        else
                            if not self.shopIsActiveMappedSignal then 215 else 214
                    else
                        v33 = if dispatch < 215 then
                            u417("BuildingStore", nil, self.shopIsActiveMappedSignal)
                        else
                            nil
                        dispatch = 216
                    end
                elseif dispatch < 218 then
                    if dispatch < 217 then
                        v32.icon = v33
                        v30 = createElement_36(v31, v32)
                    else
                        v30 = nil
                    end

                    dispatch = 218
                elseif dispatch < 219 then
                    v28.ShopGlobalIcon = v30
                    dispatch = if u434 then 220 else 219
                else
                    v30 = if dispatch < 220 then v16 else nil
                    dispatch = 221
                end
            elseif dispatch < 229 then
                if dispatch < 225 then
                    if dispatch < 223 then
                        if dispatch < 222 then
                            v28.AgeRating = v30
                            dispatch = if not FFlagEnableRestyleTopBar then 231 else 222
                        else
                            dispatch = if not FFlagUseUIOverlayForCloudPlay then 231 else 223
                        end
                    elseif dispatch < 224 then
                        dispatch = if u434 then 231 else 224
                    else
                        createElement_37 = React.createElement
                        v31 = View
                        v32 = {
                            tag = "auto-xy",
                            LayoutOrder = 4,
                            padding = {left = UDim.new(0, u56)},
                        }
                        v33 = {}
                        createElement_38 = React.createElement
                        v35 = RestyleTimer
                        v36 = {
                            followsUILessMode = true,
                            layoutOrder = 4,
                            buttonSize = Constants_2.TopBarButtonHeight * self.state.UiScale,
                        }
                        dispatch = if not FFlagTopBarSignalizeKeepOutAreas then 226 else 225
                    end
                elseif dispatch < 227 then
                    setKeepOutArea_5 = if dispatch < 226 then
                        self.keepOutAreasStore.setKeepOutArea
                    else
                        self.props.setKeepOutArea
                    dispatch = 227
                elseif dispatch < 228 then
                    v36.onAreaChanged = setKeepOutArea_5
                    dispatch = if not FFlagTopBarSignalizeKeepOutAreas then 229 else 228
                else
                    removeKeepOutArea_2 = self.keepOutAreasStore.removeKeepOutArea
                    dispatch = 230
                end
            elseif dispatch < 233 then
                if dispatch < 231 then
                    if dispatch < 230 then
                        removeKeepOutArea_2 = self.props.removeKeepOutArea
                        dispatch = 230
                    else
                        v36.onAreaRemoved = removeKeepOutArea_2
                        v33.Timer = createElement_38(v35, v36)
                        v30 = createElement_37(v31, v32, v33)
                        dispatch = 232
                    end
                elseif dispatch < 232 then
                    v30 = nil
                    dispatch = 232
                else
                    v28.RestyleTimer = v30
                    dispatch = if not u609 then 234 else 233
                end
            elseif dispatch < 235 then
                v30 = if dispatch < 234 then nil else Roact.createElement(
                    HealthBar,
                    {layoutOrder = 10}
                )
                dispatch = 235
            elseif dispatch < 236 then
                v28.HealthBar = v30
                v24.StackedElements = createElement_33(v26, v27, v28)
                v21 = createElement_24(v22, v23, v24)
                dispatch = if v21 then 237 else 236
            elseif dispatch < 237 then
                v21 = nil
                dispatch = 237
            else
                v20.UnibarLeftFrame = v21
                dispatch = if not FFlagEnableFreeTrialTopBarChip then 239 else 238
            end
        elseif dispatch < 255 then
            if dispatch < 246 then
                if dispatch < 242 then
                    if dispatch < 240 then
                        v21 = if dispatch < 239 then
                            React.createElement(
                                FreeTrialChipHost,
                                {
                                    zIndex = 2,
                                    position = UDim2.new(1, -ScreenSideOffsetTenFoot, 0, u51),
                                    size = UDim2.new(0.5, -ScreenSideOffsetTenFoot, 0, Constants_2.TopBarButtonHeight * self.state.UiScale),
                                    visible = v5,
                                }
                            )
                        else
                            nil
                        dispatch = 240
                    elseif dispatch < 241 then
                        v20.FreeTrialChipHost = v21
                        dispatch = if not u368 then 249 else 241
                    else
                        dispatch = if Right ~= Enum.HorizontalAlignment.Right then 249 else 242
                    end
                elseif dispatch < 244 then
                    if dispatch < 243 then
                        createElement_40 = Roact.createElement
                        v23 = {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 0, v7),
                            Position = v11,
                            AnchorPoint = Vector2.new(1, 0),
                        }
                        v24 = {}
                        dispatch = if not u388 then 244 else 243
                    else
                        v25 = Roact.createElement(u388)
                        dispatch = 245
                    end
                elseif dispatch < 245 then
                    v25 = nil
                    dispatch = 245
                else
                    v24.ChromeAnalytics = v25
                    v24.Padding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, v2),
                            PaddingBottom = UDim.new(0, v3),
                        }
                    )
                    v24.Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            Padding = UDim.new(0, u56),
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    )
                    v24.HealthBar = Roact.createElement(
                        HealthBar,
                        {layoutOrder = 1}
                    )
                    createElement_43 = Roact.createElement
                    v26 = u368
                    v27 = {layoutOrder = 2}
                    dispatch = if not FFlagTopBarSignalizeKeepOutAreas then 247 else 246
                end
            elseif dispatch < 250 then
                if dispatch < 248 then
                    setKeepOutArea_6 = if dispatch < 247 then
                        self.keepOutAreasStore.setKeepOutArea
                    else
                        self.props.setKeepOutArea
                    dispatch = 248
                elseif dispatch < 249 then
                    v27.onAreaChanged = setKeepOutArea_6
                    v24.Unibar = createElement_43(v26, v27)
                    v21 = createElement_40("Frame", v23, v24)
                    dispatch = if v21 then 250 else 249
                else
                    v21 = nil
                    dispatch = 250
                end
            elseif dispatch < 252 then
                if dispatch < 251 then
                    v20.UnibarRightFrame = v21
                    createElement_44 = Roact.createElement
                    v22 = "Frame"
                    v23 = {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, v7),
                        Visible = u160,
                        Position = v6,
                    }
                    v24 = {}
                    dispatch = if v8 then 253 else 251
                else
                    dispatch = if not TenFootInterface:IsEnabled() then 253 else 252
                end
            elseif dispatch < 253 then
                v25 = FFlagResponsiveUnitsDeprecateTenFoot
                dispatch = if not v25 then 266 else 253
            elseif dispatch < 254 then
                createElement_45 = Roact.createElement
                v26 = "Frame"
                v27 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0.5, -ScreenSideOffsetTenFoot, 1, 0),
                    Position = v9,
                }
                v28 = {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            Padding = UDim.new(0, u56),
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                v30 = v8
                dispatch = if not v30 then 255 else 254
            else
                v30 = Roact.createElement(
                    "Frame",
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, v4, 0, 1),
                    }
                )
                dispatch = 255
            end
        elseif dispatch < 263 then
            if dispatch < 259 then
                if dispatch < 257 then
                    if dispatch < 256 then
                        v28.Blank = v30
                        v30 = not isNewTiltIconEnabled()
                        dispatch = if not v30 then 262 else 256
                    else
                        createElement_48 = Roact.createElement
                        v31 = MenuIcon
                        v32 = {layoutOrder = 1}
                        showGameAgeRating_3 = self.props.showGameAgeRating
                        dispatch = if not showGameAgeRating_3 then 258 else 257
                    end
                elseif dispatch < 258 then
                    showGameAgeRating_3 = not v29
                    dispatch = 258
                else
                    v32.showBadgeOver12 = showGameAgeRating_3
                    dispatch = if not FFlagTopBarSignalizeKeepOutAreas then 260 else 259
                end
            elseif dispatch < 261 then
                setKeepOutArea_7 = if dispatch < 260 then
                    self.keepOutAreasStore.setKeepOutArea
                else
                    nil
                dispatch = 261
            elseif dispatch < 262 then
                v32.onAreaChanged = setKeepOutArea_7
                v30 = createElement_48(v31, v32)
                dispatch = 262
            else
                v28.MenuIcon = v30
                dispatch = if v8 then 264 else 263
            end
        elseif dispatch < 267 then
            if dispatch < 265 then
                if dispatch < 264 then
                    v30 = Roact.createElement(
                        ChatIcon,
                        {layoutOrder = 3}
                    )
                    dispatch = if v30 then 265 else 264
                else
                    v30 = nil
                    dispatch = 265
                end
            elseif dispatch < 266 then
                v28.ChatIcon = v30
                v25 = createElement_45(v26, v27, v28)
                dispatch = 266
            else
                v24.LeftFrame = v25
                dispatch = if u368 then 270 else 267
            end
        elseif dispatch < 269 then
            if dispatch < 268 then
                createElement_49 = Roact.createElement
                v27 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0.5, -ScreenSideOffsetTenFoot, 1, 0),
                    Position = v10,
                    AnchorPoint = Vector2.new(1, 0),
                }
                v28 = {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            Padding = UDim.new(0, u56),
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Right,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                v28.HealthBar = Roact.createElement(
                    HealthBar,
                    {layoutOrder = 1}
                )
                v30 = not TenFootInterface:IsEnabled()
                dispatch = if not v30 then 269 else 268
            else
                v30 = Roact.createElement(
                    MoreMenu,
                    {layoutOrder = 2}
                )
                dispatch = 269
            end
        elseif dispatch < 270 then
            v28.MoreMenu = v30
            v25 = createElement_49("Frame", v27, v28)
            dispatch = if v25 then 271 else 270
        else
            if not (dispatch < 271) then
                v24.RightFrame = v25
                v20.TopBarFrame = createElement_44(v22, v23, v24)

                return (createElement_7(v18, v19, v20))
            end

            v25 = nil
            dispatch = 271
        end
    end
end

return (RoactRodux.UNSTABLE_connect2(
    if not FFlagTopBarSignalizeMenuOpen then
        function(a1) -- Line: 1374; upvalues: FFlagTopBarSignalizeMenuOpen (val)
            if FFlagTopBarSignalizeMenuOpen then
                return nil
            end

            return {
                menuOpen = a1.displayOptions.menuOpen,
                inspectMenuOpen = a1.displayOptions.inspectMenuOpen,
            }
        end
    else
        nil,
    function(a1)
        -- Line: 1393
        -- upvalues: FFlagTopBarSignalizeScreenSize (val), SetScreenSize (val), FFlagTopBarSignalizeKeepOutAreas (val)
        -- upvalues: SetKeepOutArea (val), RemoveKeepOutArea (val)
        return {
            setScreenSize = if not FFlagTopBarSignalizeScreenSize then
                function(a1_2) -- Line: 1397; upvalues: a1 (val), SetScreenSize (upval)
                    return a1(SetScreenSize(a1_2))
                end
            else
                nil,
            setKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then
                function(a1_2, a2, a3) -- Line: 1402; upvalues: a1 (val), SetKeepOutArea (upval)
                    return a1(SetKeepOutArea(a1_2, a2, a3))
                end
            else
                nil,
            removeKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then
                function(a1_2) -- Line: 1407; upvalues: a1 (val), RemoveKeepOutArea (upval)
                    return a1(RemoveKeepOutArea(a1_2))
                end
            else
                nil,
        }
    end
)(
    (UniversalAppPolicy.UniversalAppPolicy.connect(function(a1, a2) -- Line: 1387
        return {showGameAgeRating = a1.getShowGameAgeRating()}
    end)(v1))
))