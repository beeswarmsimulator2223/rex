-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar
-- Decompile time: 24.39 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local IXPService = game:GetService("IXPService")
local LocalizationService = game:GetService("LocalizationService")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagBuildExperienceInGameShell = SharedFlags.FFlagBuildExperienceInGameShell
local shouldSkipHistoricalMessage = require(CorePackages.Workspace.Packages.ExpChat).shouldSkipHistoricalMessage
local FFlagAddTopBarScrim = require(script.Flags.FFlagAddTopBarScrim)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local DesignTokenProvider = require(CorePackages.Workspace.Packages.Style).DesignTokenProvider
local CrossExperienceVoice = require(CorePackages.Workspace.Packages.CrossExperienceVoice)
local ReactSceneUnderstanding = require(CorePackages.Packages.ReactSceneUnderstanding)
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Signals = if not FFlagBuildExperienceInGameShell then
    nil
else
    require(CorePackages.Packages.Signals)
local UIBlox = require(CorePackages.Packages.UIBlox)
local ColorMode = require(CorePackages.Packages.Foundation).Enums.ColorMode
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local RoactAppPolicy = UniversalAppPolicy.RoactAppPolicy
local AppFeaturePolicies = UniversalAppPolicy.AppFeaturePolicies
local Constants = UIBlox.App.Style.Constants
local Display = require(CorePackages.Workspace.Packages.Display)
local UiModeStyleProvider = require(CorePackages.Workspace.Packages.Style).UiModeStyleProvider
local VoiceStateContext = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local Utility = require(RobloxGui.Modules.Settings.Utility)
local TenFootInterface = require(RobloxGui.Modules.TenFootInterface)
local isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled)
local u151 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local u159 = nil
local u165 = nil

if u151 then
    u159 = require(RobloxGui.Modules.Chrome.Service)
    u165 = require(script.Components.TopBarScrim)
end

local Constants_2 = require(script.Constants)
local MenuNavigationPromptTokenMapper = require(script.TokenMappers.MenuNavigationPromptTokenMapper)
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeSetCores = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagTopBarSignalizeSetCores
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommon.Flags.FFlagTopBarSignalizeMenuOpen
local FFlagTopBarDeprecateGameInfoRodux = require(script.Flags.FFlagTopBarDeprecateGameInfoRodux)
local FFlagTopBarDeprecateGamepadNavigationDialogRodux = require(script.Flags.FFlagTopBarDeprecateGamepadNavigationDialogRodux)
local CoreScriptsErrorBoundary_2 = require(CorePackages.Workspace.Packages.CoreScriptsErrorBoundary)
local CoreScriptsErrorBoundary = CoreScriptsErrorBoundary_2.CoreScriptsErrorBoundary
local Surfaces = CoreScriptsErrorBoundary_2.Surfaces
local FFlagCoreScriptsReactTreeCrashCounter = CoreScriptsErrorBoundary_2.Flags.FFlagCoreScriptsReactTreeCrashCounter
local FFlagTopBarDeprecateChatRodux = require(script.Flags.FFlagTopBarDeprecateChatRodux)
local FFlagTopBarDeprecateDisplayOptionsRodux = require(script.Flags.FFlagTopBarDeprecateDisplayOptionsRodux)
local FFlagTopBarRefactor = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagTopBarRefactor
local FFlagEnablePlaytestModeUnibar = SharedFlags.FFlagEnablePlaytestModeUnibar
local v1 = nil

if u151 then
    if not FFlagBuildExperienceInGameShell then
        (function() -- Line: 89; upvalues: GuiService (val), Constants_2 (val), Display (val)
            local GuiInset, GuiInset_2 = GuiService:GetGuiInset()
            GuiService:SetGlobalGuiInset(GuiInset.X, Constants_2.ApplyDisplayScale(Constants_2.TopBarHeight), GuiInset_2.X, GuiInset_2.Y)

            ;(Display.GetDisplayStore()).setGuiInset({
                left = GuiInset.X,
                top = Constants_2.ApplyDisplayScale(Constants_2.TopBarHeight),
                right = GuiInset_2.X,
                bottom = GuiInset_2.Y,
            })
        end)()
    else
        local u236 = Display.GetDisplayStore(false)
        u236.setGuiInset(function(a1) -- Line: 76; upvalues: Constants_2 (val)
            return {
                left = a1.left,
                top = Constants_2.ApplyDisplayScale(Constants_2.TopBarHeight),
                right = a1.right,
                bottom = a1.bottom,
            }
        end)

        v1 = Signals.createEffect(function(a1) -- Line: 84; upvalues: u236 (val), GuiService (val)
            local v1 = u236.getGuiInset(a1)
            GuiService:SetGlobalGuiInset(v1.left, v1.top, v1.right, v1.bottom)
        end)
    end
end

local TopBarApp = if not FFlagTopBarRefactor then
    require(script.Components.TopBarApp)
else
    require(script.ComponentsV2.TopBarApp)
local Reducer = require(script.Reducer)
local SetSmallTouchDevice = require(script.Actions.SetSmallTouchDevice)
local SetInspectMenuOpen = require(script.Actions.SetInspectMenuOpen)
local SetGamepadMenuOpen = require(script.Actions.SetGamepadMenuOpen)
local SetGamepadNavigationDialogOpen = require(script.Actions.SetGamepadNavigationDialogOpen)
local UpdateUnreadMessagesBadge = require(script.Actions.UpdateUnreadMessagesBadge)
local GetCanChat = require(script.Thunks.GetCanChat)
local GetGameName = require(script.Thunks.GetGameName)
local registerSetCores = require(script.registerSetCores)
local GlobalConfig = require(script.GlobalConfig)
local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local FFlagAddMenuNavigationToggleDialog = SharedFlags.FFlagAddMenuNavigationToggleDialog
local FFlagGamepadNavigationDialogABTest = require(script.Flags.FFlagGamepadNavigationDialogABTest)
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local Component = CrossExperienceVoice.Component
local FTUX_2 = RobloxGui.Modules.FTUX
local GetFFlagEnableVRFTUXExperience = require(FTUX_2.Flags.GetFFlagEnableVRFTUXExperience)
local GetFFlagDebugEnableVRFTUXExperienceInStudio = require(FTUX_2.Flags.GetFFlagDebugEnableVRFTUXExperienceInStudio)
local PlatformEnum = require(FTUX_2.Enums.PlatformEnum)
local IsFTUXExperience = require(FTUX_2.Utility.IsFTUXExperience)
local FTUX = require(script.Parent.FTUX)
local isRunningInStudio = require(CorePackages.Workspace.Packages.AppCommonLib).isRunningInStudio
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local connectToIsSpatialChanged = (require(CorePackages.Workspace.Packages.AppCommonLib)).connectToIsSpatialChanged
local FFlagStudioDeviceSimVRSwitchFixes = SharedFlags.FFlagStudioDeviceSimVRSwitchFixes

local function SpatialRemountGate()
    -- Line: 147
    -- upvalues: React (val), isSpatial (val), connectToIsSpatialChanged (val), TopBarApp (val)
    local v1, u5 = React.useState(isSpatial())
    React.useEffect(
        function() -- Line: 149; upvalues: connectToIsSpatialChanged (upval), u5 (val)
            local u3 = connectToIsSpatialChanged(u5, true)
            return function() -- Line: 151; upvalues: u3 (val)
                u3:Disconnect()
            end
        end,
        {}
    )

    return React.createElement(
        React.Fragment,
        {key = if not v1 then "flat" else "spatial"},
        {TopBarApp = React.createElement(TopBarApp)}
    )
end

local u380 = {}
u380.__index = u380

if FFlagBuildExperienceInGameShell then
    u380._disposeGlobalGuiInsetEffect = v1
end

function u380.new()
    -- Line: 169
    -- upvalues: u380 (val), GlobalConfig (val), Roact (val), TenFootInterface (val), u151 (val), GuiService (val)
    -- upvalues: Constants_2 (val), FFlagEnablePlaytestModeUnibar (val), Rodux (val), Reducer (val)
    -- upvalues: FFlagTopBarSignalizeSetCores (val), registerSetCores (val), FFlagTopBarDeprecateChatRodux (val)
    -- upvalues: GetCanChat (val), FFlagTopBarDeprecateGameInfoRodux (val), GetGameName (val)
    -- upvalues: GetFFlagDebugEnableVRFTUXExperienceInStudio (val), isRunningInStudio (val), FTUX (val)
    -- upvalues: PlatformEnum (val), GetFFlagEnableVRFTUXExperience (val), IsFTUXExperience (val)
    -- upvalues: isNewInGameMenuEnabled (val), RobloxGui (val), FFlagTopBarDeprecateDisplayOptionsRodux (val)
    -- upvalues: SetSmallTouchDevice (val), Utility (val), ColorMode (val), Constants (val), UiModeStyleProvider (val)
    -- upvalues: FFlagStudioDeviceSimVRSwitchFixes (val), SpatialRemountGate (val), TopBarApp (val)
    -- upvalues: FFlagAddMenuNavigationToggleDialog (val), FFlagGamepadNavigationDialogABTest (val)
    -- upvalues: DesignTokenProvider (val), MenuNavigationPromptTokenMapper (val), u159 (ref), FFlagAddTopBarScrim (val)
    -- upvalues: React (val), u165 (ref), RoactRodux (val), RoactAppPolicy (val), AppFeaturePolicies (val)
    -- upvalues: LocalizationProvider (val), Localization (val), LocalizationService (val), RoactAppExperiment (val)
    -- upvalues: IXPService (val), GetFFlagEnableCrossExpVoice (val), Component (val), ReactSceneUnderstanding (val)
    -- upvalues: VoiceStateContext (val), FFlagCoreScriptsReactTreeCrashCounter (val), CoreScriptsErrorBoundary (val)
    -- upvalues: Surfaces (val), CorePackages (val), CoreGui (val), shouldSkipHistoricalMessage (val)
    -- upvalues: UpdateUnreadMessagesBadge (val), FFlagTopBarDeprecateGamepadNavigationDialogRodux (val)
    local u3 = setmetatable(
        {},
        u380
    )

    if GlobalConfig.propValidation then
        Roact.setGlobalConfig({propValidation = true})
    end

    if GlobalConfig.elementTracing then
        Roact.setGlobalConfig({elementTracing = true})
    end

    if not TenFootInterface:IsEnabled() and not u151 then
        GuiService:SetGlobalGuiInset(0, Constants_2.TopBarHeight, 0, 0)
    end

    if FFlagEnablePlaytestModeUnibar then
        require(script.initPlaytestMode)()
    end

    u3.store = Rodux.Store.new(
        Reducer,
        nil,
        {Rodux.thunkMiddleware}
    )

    if not FFlagTopBarSignalizeSetCores then
        registerSetCores(u3.store)
    end

    if not FFlagTopBarDeprecateChatRodux then
        u3.store:dispatch(GetCanChat)
    end

    if not FFlagTopBarDeprecateGameInfoRodux then
        u3.store:dispatch(GetGameName)
    end

    if GetFFlagDebugEnableVRFTUXExperienceInStudio() and isRunningInStudio() then
        FTUX.mountFtuxMenu(PlatformEnum.QuestVR)
    end

    if GetFFlagEnableVRFTUXExperience() and IsFTUXExperience(PlatformEnum.QuestVR) then
        FTUX.mountFtuxMenu(PlatformEnum.QuestVR)
    end

    if isNewInGameMenuEnabled() then
        require(RobloxGui.Modules.InGameMenuInit).mountInGameMenu()
    end

    if not FFlagTopBarDeprecateDisplayOptionsRodux then
        coroutine.wrap(function() -- Line: 226; upvalues: u3 (val), SetSmallTouchDevice (upval), Utility (upval)
            u3.store:dispatch((SetSmallTouchDevice((Utility:IsSmallTouchScreen()))))
        end)()
    end

    local u106 = {themeName = ColorMode.Dark, fontName = Constants.FontName.Gotham}

    local function wrapWithUiModeStyleProvider(a1)
        -- Line: 236
        -- upvalues: Roact (upval), UiModeStyleProvider (upval), u106 (val)
        return {
            UiModeStyleProvider = Roact.createElement(
                UiModeStyleProvider,
                {style = u106},
                a1
            ),
        }
    end

    local v1 = if not FFlagStudioDeviceSimVRSwitchFixes then
        Roact.createElement(TopBarApp)
    else
        Roact.createElement(SpatialRemountGate)

    if FFlagAddMenuNavigationToggleDialog or FFlagGamepadNavigationDialogABTest then
        v1 = Roact.createElement(
            DesignTokenProvider,
            {
                tokenMappers = {
                    MenuNavigationPrompt = if not FFlagGamepadNavigationDialogABTest then nil else MenuNavigationPromptTokenMapper,
                },
            },
            {TopBarApp = v1}
        )
    end

    local v2 = u159
        and FFlagAddTopBarScrim
            and React.createElement(
                "ScreenGui",
                {
                    IgnoreGuiInset = true,
                    DisplayOrder = -2,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                },
                {TopBarScrim = React.createElement(u165)}
            )
    local createElement_3 = Roact.createElement
    local StoreProvider = RoactRodux.StoreProvider
    local v3 = {store = u3.store}
    local v4 = {}
    local createElement_4 = Roact.createElement
    local Provider = RoactAppPolicy.Provider
    local v5 = {}
    local createElement_5 = Roact.createElement
    local v6 = {localization = Localization.new(LocalizationService.RobloxLocaleId)}
    local v7 = {}
    local createFragment = Roact.createFragment
    local v8 = {
        RoactAppExperimentProvider = Roact.createElement(
            RoactAppExperiment.Provider,
            {value = IXPService},
            {TopBarApp = v1, TopBarScrim = v2}
        ),
    }
    v8.CrossExperienceVoice = GetFFlagEnableCrossExpVoice() and Roact.createElement(Component) or nil
    v7.ExperimentProvider = createFragment(v8)
    v5.LocalizationProvider = createElement_5(LocalizationProvider, v6, v7)
    v4.PolicyProvider = createElement_4(
        Provider,
        {policy = {AppFeaturePolicies}},
        (wrapWithUiModeStyleProvider(v5))
    )
    u3.root = createElement_3(StoreProvider, v3, v4)
    u3.root = Roact.createElement(ReactSceneUnderstanding.SceneAnalysisProvider, nil, u3.root)
    u3.root = Roact.createElement(VoiceStateContext.Provider, nil, u3.root)
    u3.root = Roact.createElement(
        "Folder",
        {Name = "TopBarApp"},
        u3.root
    )

    if FFlagCoreScriptsReactTreeCrashCounter then
        u3.root = Roact.createElement(
            CoreScriptsErrorBoundary,
            {surface = Surfaces.TopBar},
            u3.root
        )
    end

    if not require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.teamCreateUtils).isViewer() then
        u3.element = Roact.mount(u3.root, CoreGui, "TopBar")
    end

    if not FFlagTopBarDeprecateChatRodux then
        (game:GetService("TextChatService")).MessageReceived:Connect(function(a1)
            -- Line: 322
            -- upvalues: shouldSkipHistoricalMessage (upval), u3 (val), UpdateUnreadMessagesBadge (upval)
            if shouldSkipHistoricalMessage(a1) then
                return
            end

            u3.store:dispatch((UpdateUnreadMessagesBadge(1)))
        end)
    end

    if FFlagGamepadNavigationDialogABTest and not FFlagTopBarDeprecateGamepadNavigationDialogRodux then
        local UserInputService = game:GetService("UserInputService")
        local u316 = nil

        if not UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1) then
            u316 = (UserInputService.GamepadConnected:Connect(function() -- Line: 342; upvalues: u3 (val), u316 (ref)
                u3:setGamepadNavigationDialogOpen(true)

                if u316 then
                    u316:Disconnect()

                    u316 = nil
                end
            end))
        else
            u3:setGamepadNavigationDialogOpen(true)
        end

        ;(GuiService:GetPropertyChangedSignal("MenuIsOpen")):Connect(function() -- Line: 333; upvalues: u316 (ref)
            if u316 then
                u316:Disconnect()

                u316 = nil
            end
        end)
    end

    return u3
end

function u380.setInspectMenuOpen(a1, a2)
    -- Line: 354
    -- upvalues: FFlagTopBarSignalizeMenuOpen (val), SetInspectMenuOpen (val)
    if FFlagTopBarSignalizeMenuOpen then
        return
    end

    a1.store:dispatch((SetInspectMenuOpen(a2)))
end

function u380.setGamepadMenuOpen(a1, a2) -- Line: 361; upvalues: SetGamepadMenuOpen (val)
    a1.store:dispatch((SetGamepadMenuOpen(a2)))
end

function u380:setGamepadNavigationDialogOpen(a2)
    -- Line: 365
    -- upvalues: FFlagTopBarDeprecateDisplayOptionsRodux (val), SetGamepadNavigationDialogOpen (val)
    if not FFlagTopBarDeprecateDisplayOptionsRodux then
        self.store:dispatch((SetGamepadNavigationDialogOpen(a2)))
    end
end

return (u380.new())