-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu
-- Decompile time: 8.19 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local GuiService = game:GetService("GuiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local UIBlox = InGameMenuDependencies.UIBlox
local FeedbackManagerInjectionContextProvider = (require(CorePackages.Workspace.Packages.InteractionFeedback)).FeedbackManagerInjectionContextProvider
local AppInteractionFeedbackProvider = require(CorePackages.Workspace.Packages.RobloxAppInteractionFeedbackConfig).AppInteractionFeedbackProvider
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local bindMenuActions = require(script.SetupFunctions.bindMenuActions)
local registerSetCores = require(script.SetupFunctions.registerSetCores)
local requestGameNameAndDescription = require(script.SetupFunctions.requestGameNameAndDescription)
local createStore = require(script.createStore)
local App = require(script.Components.App)
local FocusHandlerContextProvider = require(script.Components.Connection.FocusHandlerUtils.FocusHandlerContextProvider)
local initVoiceChatStore = require(RobloxGui.Modules.VoiceChat.initVoiceChatStore)
local TrustAndSafety = require(RobloxGui.Modules.TrustAndSafety)
local SetLocaleId = require(script.Actions.SetLocaleId)
local SetInspectMenuEnabled = require(script.Actions.SetInspectMenuEnabled)
local SetCurrentPage = require(script.Actions.SetCurrentPage)
local SetScreenSize = require(script.Actions.SetScreenSize)
local SetMenuIconTooltipOpen = require(script.Actions.SetMenuIconTooltipOpen)
local SetRespawning = require(script.Actions.SetRespawning)
local OpenMenu = require(script.Thunks.OpenMenu)
local CloseMenu = require(script.Thunks.CloseMenu)
local InGameMenuPolicy = require(script.InGameMenuPolicy)
local GlobalConfig = require(script.GlobalConfig)
local Constants = require(script.Resources.Constants)
local GetFFlagIGMGamepadSelectionHistory = require(script.Flags.GetFFlagIGMGamepadSelectionHistory)
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent_2 = Instance.new("BindableEvent")
local u168 = createStore()

return {
    mountInGameMenu = function()
        -- Line: 56
        -- upvalues: registerSetCores (val), u168 (val), bindMenuActions (val), requestGameNameAndDescription (val)
        -- upvalues: GlobalConfig (val), Roact (val), BindableEvent (val), BindableEvent_2 (val), Localization (val)
        -- upvalues: LocalizationService (val), SetLocaleId (val), SetInspectMenuEnabled (val), GuiService (val)
        -- upvalues: initVoiceChatStore (val), renderWithCoreScriptsStyleProvider (val), LocalizationProvider (val)
        -- upvalues: SelectionCursorProvider (val), GetFFlagIGMGamepadSelectionHistory (val)
        -- upvalues: FocusHandlerContextProvider (val), App (val), AppInteractionFeedbackProvider (val)
        -- upvalues: FeedbackManagerInjectionContextProvider (val), Constants (val), SetScreenSize (val)
        -- upvalues: RoactRodux (val), InGameMenuPolicy (val), CoreGui (val)
        registerSetCores(u168)
        bindMenuActions(u168)
        requestGameNameAndDescription(u168)

        if GlobalConfig.propValidation then
            Roact.setGlobalConfig({propValidation = true})
        end

        if GlobalConfig.elementTracing then
            Roact.setGlobalConfig({elementTracing = true})
        end

        u168.changed:connect(function(a1, a2) -- Line: 72; upvalues: BindableEvent (upval), BindableEvent_2 (upval)
            if a1.isMenuOpen ~= a2.isMenuOpen then
                BindableEvent:Fire(a1.isMenuOpen)
            end

            local enabled = a1.respawn.enabled
            local enabled_2 = a2.respawn.enabled
            local customCallback = a1.respawn.customCallback
            local customCallback_2 = a2.respawn.customCallback

            if enabled ~= enabled_2 and customCallback ~= customCallback_2 then
                BindableEvent_2:Fire(enabled, customCallback)
            end
        end)

        local u31 = Localization.new(LocalizationService.RobloxLocaleId)
        u168:dispatch((SetLocaleId(LocalizationService.RobloxLocaleId)))

        ;(LocalizationService:GetPropertyChangedSignal("RobloxLocaleId")):Connect(function()
            -- Line: 90
            -- upvalues: u31 (val), LocalizationService (upval), u168 (upval), SetLocaleId (upval)
            u31:SetLocale(LocalizationService.RobloxLocaleId)
            u168:dispatch((SetLocaleId(LocalizationService.RobloxLocaleId)))
        end)

        u168:dispatch((SetInspectMenuEnabled((GuiService:GetInspectMenuEnabled()))))

        GuiService.InspectMenuEnabledChangedSignal:Connect(function(a1)
            -- Line: 96
            -- upvalues: u168 (upval), SetInspectMenuEnabled (upval)
            u168:dispatch((SetInspectMenuEnabled(a1)))
        end)

        initVoiceChatStore(u168)

        local v1 = {}
        local createElement = Roact.createElement
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = {}
        local v4 = GetFFlagIGMGamepadSelectionHistory()
            and Roact.createElement(
                FocusHandlerContextProvider,
                {},
                {InGameMenu = Roact.createElement(App)}
            )
            or nil
        v3.FocusHandlerContextProvider = v4
        v3.InGameMenu = not GetFFlagIGMGamepadSelectionHistory() and Roact.createElement(App)
            or nil
        v2.CursorProvider = createElement_2(
            SelectionCursorProvider,
            {},
            v3
        )
        v1.LocalizationProvider = createElement(
            LocalizationProvider,
            {localization = u31},
            v2
        )
        local v5 = Roact.createElement(
            AppInteractionFeedbackProvider,
            {},
            {
                tree = Roact.createElement(
                    FeedbackManagerInjectionContextProvider,
                    nil,
                    {tree = renderWithCoreScriptsStyleProvider(v1)}
                ),
            }
        )
        local createElement_6 = Roact.createElement
        local v6 = {
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = Constants.DisplayOrder.RootMenu,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            AutoLocalize = false,
        }

        v6[Roact.Change.AbsoluteSize] = function(a1) -- Line: 128; upvalues: u168 (upval), SetScreenSize (upval)
            u168:dispatch((SetScreenSize(a1.AbsoluteSize)))
        end

        local v7 = {}
        local createElement_7 = Roact.createElement
        local StoreProvider = RoactRodux.StoreProvider
        local v8 = {
            PolicyProvider = Roact.createElement(
                InGameMenuPolicy.Provider,
                {policy = {InGameMenuPolicy.Mapper}},
                {ThemeProvider = v5}
            ),
        }
        v7.StoreProvider = createElement_7(
            StoreProvider,
            {store = u168},
            v8
        )

        Roact.mount(createElement_6("ScreenGui", v6, v7), CoreGui, "InGameMenu")
    end,
    openInGameMenu = function(a1) -- Line: 145; upvalues: u168 (val), OpenMenu (val), Constants (val)
        u168:dispatch((OpenMenu(Constants.AnalyticsMenuOpenTypes.TopbarButton, a1)))
    end,
    closeInGameMenu = function() -- Line: 149; upvalues: CloseMenu (val), u168 (val)
        CloseMenu(u168)
    end,
    openReportDialog = function(a1, a2) -- Line: 153; upvalues: u168 (val), OpenMenu (val), Constants (val), TrustAndSafety (val)
        u168:dispatch((OpenMenu(Constants.AnalyticsMenuOpenTypes.ReportAbuseTriggered, Constants.ReportDialogKey)))
        TrustAndSafety.openReportDialogForPlayer(a1, if a2 == nil then Constants.AnalyticsInGameMenuName else a2)
    end,
    openGameSettingsPage = function() -- Line: 159; upvalues: u168 (val), OpenMenu (val), Constants (val), SetCurrentPage (val)
        u168:dispatch((OpenMenu(Constants.AnalyticsMenuOpenTypes.SettingsTriggered)))
        u168:dispatch((SetCurrentPage("GameSettings")))
    end,
    openGameLeavePage = function() -- Line: 164; upvalues: u168 (val), OpenMenu (val), Constants (val), SetCurrentPage (val)
        u168:dispatch((OpenMenu(Constants.AnalyticsMenuOpenTypes.GamepadLeaveGame)))
        u168:dispatch((SetCurrentPage(Constants.LeaveGamePromptPageKey)))
    end,
    openCharacterResetPage = function()
        -- Line: 169
        -- upvalues: u168 (val), OpenMenu (val), Constants (val), SetCurrentPage (val), SetRespawning (val)
        u168:dispatch((OpenMenu(Constants.AnalyticsMenuOpenTypes.GamepadResetCharacter)))
        u168:dispatch((SetCurrentPage(Constants.MainPagePageKey)))
        u168:dispatch((SetRespawning(true)))
    end,
    openPlayersPage = function() -- Line: 175; upvalues: u168 (val), OpenMenu (val), Constants (val), SetCurrentPage (val)
        u168:dispatch((OpenMenu(Constants.AnalyticsMenuOpenTypes.PlayersTriggered)))
        u168:dispatch((SetCurrentPage("Players")))
    end,
    getOpenChangedEvent = function() -- Line: 180; upvalues: BindableEvent (val)
        return BindableEvent
    end,
    getOpen = function() -- Line: 184; upvalues: u168 (val)
        return u168:getState().isMenuOpen
    end,
    getRespawnBehaviour = function() -- Line: 188; upvalues: u168 (val)
        local v1 = u168:getState()
        return v1.respawn.enabled, v1.respawn.customCallback
    end,
    getRespawnBehaviourChangedEvent = function() -- Line: 193; upvalues: BindableEvent_2 (val)
        return BindableEvent_2
    end,
    setMenuIconTooltipOpen = function(a1) -- Line: 197; upvalues: u168 (val), SetMenuIconTooltipOpen (val)
        u168:dispatch((SetMenuIconTooltipOpen(a1)))
    end,
}