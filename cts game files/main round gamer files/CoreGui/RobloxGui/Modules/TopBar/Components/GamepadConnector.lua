-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.GamepadConnector
-- Decompile time: 21.47 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local GamepadService = game:GetService("GamepadService")
local AppCommonLib = require(CorePackages.Workspace.Packages.AppCommonLib)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local u42 = Responsive.GetInputModeStore(false)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local AppUserLayers = require(CorePackages.Workspace.Packages.ExperimentLayers).AppUserLayers
local Signals = require(CorePackages.Packages.Signals)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagShowUnibarOnVirtualCursor = SharedFlags.FFlagShowUnibarOnVirtualCursor
local FFlagConsoleChatUseChromeFocusUtils = SharedFlags.FFlagConsoleChatUseChromeFocusUtils
local FFlagExperienceMenuGamepadExposureEnabled = SharedFlags.FFlagExperienceMenuGamepadExposureEnabled
local EngineFeature = game:GetEngineFeature("PTFBackButtonAlwaysAsButtonB")
local Parent = script.Parent.Parent.Parent
local TopBar = Parent.TopBar
local FFlagAddTopBarScrim = require(TopBar.Flags.FFlagAddTopBarScrim)
local FFlagUseObservableDefaultForChromeFocused = require(TopBar.Flags.FFlagUseObservableDefaultForChromeFocused)
local VRService = if not require(Parent.Flags.FFlagVRFlatPresentationCoreScripts)
    or not game:GetEngineFeature("VRFlatPresentationModeAvailable") then
    nil
else
    game:GetService("VRService")
local IsFlatVRPresentation = require(TopBar.IsFlatVRPresentation)
local isSpatial = AppCommonLib.isSpatial
local LogGamepadOpenExperienceControlsMenu = require(TopBar:WaitForChild("Telemetry")).LogGamepadOpenExperienceControlsMenu
local Chrome = Parent.Chrome
local u129 = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local Service = if not u129 then nil else require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local FocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local ObservableValue = if FFlagUseObservableDefaultForChromeFocused then
    ChromeUtils.ObservableValue
else
    if not u129 then
        nil
    else
        if not FFlagEnableConsoleExpControls then nil else ChromeUtils.ObservableValue
local Constants = if not u129 then nil else require(Chrome.ChromeShared.Unibar.Constants)
local ToastNotificationConstants = require(CorePackages.Workspace.Packages.ToastNotification).ToastNotificationConstants
local Constants_2 = require(script.Parent.Parent.Constants)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local PlayerList = Parent.PlayerList
local PlayerListManager = require(PlayerList.PlayerListManager)
local MenuIconSelectedSignal = FocusUtils.MenuIconSelectedSignal
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagEnableUISelector = CoreGuiCommon.Flags.FFlagEnableUISelector
local GetUiSelectorSignalStore = if not FFlagEnableUISelector then
    nil
else
    CoreGuiCommon.Stores.GetUiSelectorSignalStore
local u224 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetFocusNavigationStore(false)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local getSideSheetVisibility = require(CorePackages.Workspace.Packages.InExperienceSideSheet).getSideSheetVisibility
local u237 = nil
local u238 = nil
local u239 = nil

task.spawn(function() -- Line: 74; upvalues: u237 (ref), CoreGui (val), u238 (ref), u239 (ref)
    u237 = CoreGui:WaitForChild("ToastNotification", 3)
    u238 = if u237 == nil then nil else u237:WaitForChild("ToastNotificationWrapper", 3)
    u239 = if u238 == nil then nil else u238:FindFirstChild("Toast", true)
end)

local function createSelectedCoreObject() -- Line: 132; upvalues: ObservableValue (val), GuiService (val)
    local u4 = ObservableValue.new(GuiService.SelectedCoreObject)
    ;(GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
        -- Line: 134
        -- upvalues: u4 (val), GuiService (upval)
        u4:set(GuiService.SelectedCoreObject)
    end)

    return u4
end

local function isInputGamepad(a1) -- Line: 141; upvalues: Constants_2 (val)
    for i, j in Constants_2.GamepadInputTypes do
        if a1 == j then
            return true
        end
    end

    return false
end

local u265 = {}
u265.__index = u265

function u265.new()
    -- Line: 154
    -- upvalues: GuiService (val), Service (val), FFlagUseObservableDefaultForChromeFocused (val), ObservableValue (val)
    -- upvalues: u129 (val), FFlagEnableConsoleExpControls (val), UserInputService (val), Constants_2 (val)
    -- upvalues: SettingsShowSignal (val), PlayerListManager (val), isSpatial (val), FFlagEnableUISelector (val)
    -- upvalues: GetUiSelectorSignalStore (val), FFlagShowUnibarOnVirtualCursor (val), GamepadService (val)
    -- upvalues: IsFlatVRPresentation (val), VRService (val), MenuIconSelectedSignal (val), FFlagAddTopBarScrim (val)
    -- upvalues: Signals (val), u265 (val)
    local u35, v1, v2
    local u0 = {_loggedExperienceMenuGamepadExposure = false}
    u0._devSetCoreGuiNavEnabled = GuiService.CoreGuiNavigationEnabled
    u0._chromeFocused = if not Service then
        if not FFlagUseObservableDefaultForChromeFocused then false else ObservableValue.new(false)
    else
        Service:inFocusNav()
    u0._lastMenuButtonPress = 0
    u0._dismissFocusConnections = {}

    if not u129 or not FFlagEnableConsoleExpControls then
        u35 = nil
    else
        u35 = ObservableValue.new(GuiService.SelectedCoreObject)
        ;(GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
            -- Line: 134
            -- upvalues: u35 (val), GuiService (upval)
            u35:set(GuiService.SelectedCoreObject)
        end)
    end

    u0._selectedCoreObject = u35
    u0._connections = {}

    if u129 and FFlagEnableConsoleExpControls then
        local v3
        local new = ObservableValue.new
        local LastInputType = UserInputService:GetLastInputType()

        for i, j in Constants_2.GamepadInputTypes do
            if LastInputType == j then
                u0._gamepadActive = new(true)
                u0._tiltMenuOpen = ObservableValue.new(false)
                u0._playerListModalOpen = ObservableValue.new(false)
                u0._showTopBar = ObservableValue.new(true)

                UserInputService.LastInputTypeChanged:Connect(function(a1)
                    -- Line: 174
                    -- upvalues: u0 (val), Constants_2 (upval)
                    local _gamepadActive

                    for i, j in Constants_2.GamepadInputTypes do
                        if a1 == j then
                            u0._gamepadActive:set(true)
                            return
                        end
                    end

                    _gamepadActive:set(false)
                end)

                SettingsShowSignal:connect(function(a1) -- Line: 178; upvalues: u0 (val)
                    u0._tiltMenuOpen:set(a1)
                end)

                ;(PlayerListManager:GetVisibilityChangedEvent()).Event:Connect(function()
                    -- Line: 182
                    -- upvalues: PlayerListManager (upval), u0 (val)
                    u0._playerListModalOpen:set((PlayerListManager:GetIsModal()) and PlayerListManager:GetVisibility())
                end)

                if not isSpatial() then
                    function v3()
                        -- Line: 188
                        -- upvalues: u0 (val), FFlagEnableUISelector (upval), GetUiSelectorSignalStore (upval)
                        -- upvalues: UserInputService (upval), FFlagShowUnibarOnVirtualCursor (upval)
                        -- upvalues: GamepadService (upval), IsFlatVRPresentation (upval), VRService (upval)
                        -- upvalues: GuiService (upval)
                        local TouchEnabled = not u0._gamepadActive:get()
                            or u0._chromeFocused:get()
                                or (if u0._selectedCoreObject:get() == nil then
                                    UserInputService.TouchEnabled
                                        or u0._tiltMenuOpen:get()
                                            or u0._playerListModalOpen:get()
                                                or FFlagShowUnibarOnVirtualCursor
                                                    and GamepadService.GamepadCursorEnabled
                                                    or GamepadService.GamepadCursorEnabled
                                                        or IsFlatVRPresentation(VRService)
                                else
                                    not FFlagEnableUISelector
                                        or not GetUiSelectorSignalStore(false).getVisibility()
                                            or UserInputService.TouchEnabled
                                                or u0._tiltMenuOpen:get()
                                                    or u0._playerListModalOpen:get()
                                                        or FFlagShowUnibarOnVirtualCursor
                                                            and GamepadService.GamepadCursorEnabled
                                                            or GamepadService.GamepadCursorEnabled
                                                                or IsFlatVRPresentation(VRService))
                        u0._showTopBar:set(TouchEnabled)

                        if TouchEnabled then
                            GuiService.CoreGuiNavigationEnabled = true
                            return
                        end

                        GuiService.CoreGuiNavigationEnabled = u0._devSetCoreGuiNavEnabled
                    end

                    u0._selectedCoreObject:connect(v3)
                    u0._chromeFocused:connect(v3)
                    u0._tiltMenuOpen:connect(v3)
                    ;(GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled")):Connect(v3)

                    if VRService then
                        (VRService:GetPropertyChangedSignal("VRSessionActive")):Connect(v3)
                        ;(VRService:GetPropertyChangedSignal("VREnabled")):Connect(v3)
                    end

                    u0._gamepadActive:connect(v3, true)
                end

                if FFlagEnableConsoleExpControls then
                    (GuiService:GetPropertyChangedSignal("CoreGuiNavigationEnabled")):Connect(function()
                        -- Line: 221
                        -- upvalues: u0 (val), GuiService (upval)
                        u0._devSetCoreGuiNavEnabled = GuiService.CoreGuiNavigationEnabled
                    end)
                end

                function u0._isTopBarFocused()
                    -- Line: 225
                    -- upvalues: GamepadService (upval), u0 (val), MenuIconSelectedSignal (upval)
                    if GamepadService.GamepadCursorEnabled then
                        return false
                    end

                    return u0._chromeFocused:get() or MenuIconSelectedSignal:get()
                end

                if FFlagAddTopBarScrim then
                    v1, v2 = Signals.createSignal((u0._isTopBarFocused()))
                    u0._topBarFocused = v1
                    u0._setTopBarFocused = v2
                end

                return (setmetatable(u0, u265))
            end
        end

        u0._gamepadActive = new(false)
        u0._tiltMenuOpen = ObservableValue.new(false)
        u0._playerListModalOpen = ObservableValue.new(false)
        u0._showTopBar = ObservableValue.new(true)

        UserInputService.LastInputTypeChanged:Connect(function(a1)
            -- Line: 174
            -- upvalues: u0 (val), Constants_2 (upval)
            local _gamepadActive

            for i, j in Constants_2.GamepadInputTypes do
                if a1 == j then
                    u0._gamepadActive:set(true)
                    return
                end
            end

            _gamepadActive:set(false)
        end)

        SettingsShowSignal:connect(function(a1) -- Line: 178; upvalues: u0 (val)
            u0._tiltMenuOpen:set(a1)
        end)

        ;(PlayerListManager:GetVisibilityChangedEvent()).Event:Connect(function()
            -- Line: 182
            -- upvalues: PlayerListManager (upval), u0 (val)
            u0._playerListModalOpen:set((PlayerListManager:GetIsModal()) and PlayerListManager:GetVisibility())
        end)

        if not isSpatial() then
            function v3()
                -- Line: 188
                -- upvalues: u0 (val), FFlagEnableUISelector (upval), GetUiSelectorSignalStore (upval)
                -- upvalues: UserInputService (upval), FFlagShowUnibarOnVirtualCursor (upval), GamepadService (upval)
                -- upvalues: IsFlatVRPresentation (upval), VRService (upval), GuiService (upval)
                local TouchEnabled = not u0._gamepadActive:get()
                    or u0._chromeFocused:get()
                        or (if u0._selectedCoreObject:get() == nil then
                            UserInputService.TouchEnabled
                                or u0._tiltMenuOpen:get()
                                    or u0._playerListModalOpen:get()
                                        or FFlagShowUnibarOnVirtualCursor
                                            and GamepadService.GamepadCursorEnabled
                                            or GamepadService.GamepadCursorEnabled
                                                or IsFlatVRPresentation(VRService)
                        else
                            not FFlagEnableUISelector
                                or not GetUiSelectorSignalStore(false).getVisibility()
                                    or UserInputService.TouchEnabled
                                        or u0._tiltMenuOpen:get()
                                            or u0._playerListModalOpen:get()
                                                or FFlagShowUnibarOnVirtualCursor
                                                    and GamepadService.GamepadCursorEnabled
                                                    or GamepadService.GamepadCursorEnabled
                                                        or IsFlatVRPresentation(VRService))
                u0._showTopBar:set(TouchEnabled)

                if TouchEnabled then
                    GuiService.CoreGuiNavigationEnabled = true
                    return
                end

                GuiService.CoreGuiNavigationEnabled = u0._devSetCoreGuiNavEnabled
            end

            u0._selectedCoreObject:connect(v3)
            u0._chromeFocused:connect(v3)
            u0._tiltMenuOpen:connect(v3)
            ;(GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled")):Connect(v3)

            if VRService then
                (VRService:GetPropertyChangedSignal("VRSessionActive")):Connect(v3)
                ;(VRService:GetPropertyChangedSignal("VREnabled")):Connect(v3)
            end

            u0._gamepadActive:connect(v3, true)
        end
    end

    if FFlagEnableConsoleExpControls then
        (GuiService:GetPropertyChangedSignal("CoreGuiNavigationEnabled")):Connect(function()
            -- Line: 221
            -- upvalues: u0 (val), GuiService (upval)
            u0._devSetCoreGuiNavEnabled = GuiService.CoreGuiNavigationEnabled
        end)
    end

    function u0._isTopBarFocused()
        -- Line: 225
        -- upvalues: GamepadService (upval), u0 (val), MenuIconSelectedSignal (upval)
        if GamepadService.GamepadCursorEnabled then
            return false
        end

        return u0._chromeFocused:get() or MenuIconSelectedSignal:get()
    end

    if FFlagAddTopBarScrim then
        v1, v2 = Signals.createSignal((u0._isTopBarFocused()))
        u0._topBarFocused = v1
        u0._setTopBarFocused = v2
    end

    return (setmetatable(u0, u265))
end

function u265.connectToTopbar(a1)
    -- Line: 240
    -- upvalues: u129 (val), FFlagEnableConsoleExpControls (val), ContextActionService (val), EngineFeature (val)
    -- upvalues: GuiService (val), FFlagAddTopBarScrim (val), Service (val), Constants (val)
    -- upvalues: MenuIconSelectedSignal (val)
    if u129 then
        if FFlagEnableConsoleExpControls then
            a1:disconnectFromTopbar()
        end

        ContextActionService:BindCoreAction("FocusGamepadToTopbar", a1:_bindSelf(a1._toggleTopbar), false, Enum.KeyCode.ButtonStart)

        if EngineFeature then
            ContextActionService:BindCoreAction("ToggleUISelector", a1:_bindSelf(a1._toggleUiSelector), false, Enum.KeyCode.ButtonB)
        end

        local function v1()
            -- Line: 259
            -- upvalues: a1 (val), GuiService (upval), FFlagAddTopBarScrim (upval), Service (upval), Constants (upval)
            local v1 = a1:_isTopBarFocused()
            GuiService:SetMenuIsOpen(v1, "TopbarMenu")

            if FFlagAddTopBarScrim then
                a1._setTopBarFocused(v1)
            end

            if not v1 then
                a1:_removeDismissFocusConnections()
                return
            end

            Service:setShortcutBar(Constants.UNIBAR_SHORTCUTBAR_ID)
            a1:_addDismissFocusConnections()
        end

        table.insert(a1._connections, (a1._chromeFocused:connect(v1)))
        table.insert(a1._connections, (MenuIconSelectedSignal:connect(v1)))
    end
end

function u265:disconnectFromTopbar() -- Line: 279; upvalues: ContextActionService (val), EngineFeature (val)
    for i, j in self._connections do
        j:disconnect()
    end

    self._connections = {}
    self:_removeDismissFocusConnections()
    ContextActionService:UnbindCoreAction("FocusGamepadToTopbar")

    if EngineFeature then
        ContextActionService:UnbindCoreAction("ToggleUISelector")
    end
end

function u265.getSelectedCoreObject(a1) -- Line: 292
    return a1._selectedCoreObject
end

function u265.getShowTopBar(a1) -- Line: 296
    return a1._showTopBar
end

function u265.getGamepadActive(a1) -- Line: 300
    return a1._gamepadActive
end

function u265.topBarFocused(a1, a2) -- Line: 304; upvalues: FFlagAddTopBarScrim (val)
    if not FFlagAddTopBarScrim then
        return
    end

    return a1._topBarFocused(a2)
end

function u265:_addDismissFocusConnections()
    -- Line: 312
    -- upvalues: UserInputService (val), u42 (val), Responsive (val)
    self._dismissFocusConnections = {
        (UserInputService.InputEnded:Connect(function(a1, a2)
            -- Line: 314
            -- upvalues: u42 (upval), Responsive (upval), self (val)
            -- types: a1: userdata, a2: boolean
            local v1 = u42.getLastInputType(false)
            local v2 = false

            if v1 == Responsive.Input.Pointer then
                v2 = a1.UserInputType ~= Enum.UserInputType.Keyboard
            end

            local v3 = v1 == Responsive.Input.Touch

            if v2 or v3 and not a2 then
                self:_unfocusGamepadFromTopBar()
            end
        end)),
    }
end

function u265:_removeDismissFocusConnections() -- Line: 330
    for i, j in self._dismissFocusConnections do
        j:Disconnect()
    end

    self._dismissFocusConnections = {}
end

function u265._toggleTopbar(a1, a2, a3, a4)
    -- Line: 337
    -- upvalues: u129 (val), FFlagEnableConsoleExpControls (val), EngineFeature (val), FFlagEnableUISelector (val)
    -- upvalues: UserInputService (val), Service (val), isSideSheetEnabled (val), getSideSheetVisibility (val)
    -- upvalues: u224 (val), LogGamepadOpenExperienceControlsMenu (val), PlayerListManager (val)
    if u129 and not a1:_focusToastNotification(a3) then
        local v1

        if not FFlagEnableConsoleExpControls and a3 == Enum.UserInputState.End then
            if not EngineFeature
                and FFlagEnableUISelector
                and not UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.ButtonSelect) then
                return a1:_toggleUiSelector(a2, a3, a4)
            end

            if not FFlagEnableConsoleExpControls then
                a1:_toggleUnibarMenu()

                if PlayerListManager:GetIsModal() and PlayerListManager:GetVisibility() then
                    PlayerListManager:SetVisibility(false)
                end

                return Enum.ContextActionResult.Sink
            end

            if Service:integrations().nine_dot == nil then
                return Enum.ContextActionResult.Pass
            end

            if isSideSheetEnabled and getSideSheetVisibility() then
                return Enum.ContextActionResult.Pass
            end

            v1 = not (a1:_isTopBarFocused() or u224.getChatInputBarFocused(false))

            if not v1 then
                a1:_unfocusGamepadFromTopBar()
            else
                a1:_focusGamepadToTopBar()
            end

            a1:_logExperienceMenuGamepadExposure()
            LogGamepadOpenExperienceControlsMenu(v1)

            if PlayerListManager:GetIsModal() and PlayerListManager:GetVisibility() then
                PlayerListManager:SetVisibility(false)
            end

            return Enum.ContextActionResult.Sink
        end

        if FFlagEnableConsoleExpControls and a3 == Enum.UserInputState.Begin then
            if not EngineFeature
                and FFlagEnableUISelector
                and not UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.ButtonSelect) then
                return a1:_toggleUiSelector(a2, a3, a4)
            end

            if not FFlagEnableConsoleExpControls then
                a1:_toggleUnibarMenu()

                if PlayerListManager:GetIsModal() and PlayerListManager:GetVisibility() then
                    PlayerListManager:SetVisibility(false)
                end

                return Enum.ContextActionResult.Sink
            end

            if Service:integrations().nine_dot == nil then
                return Enum.ContextActionResult.Pass
            end

            if isSideSheetEnabled and getSideSheetVisibility() then
                return Enum.ContextActionResult.Pass
            end

            v1 = not (a1:_isTopBarFocused() or u224.getChatInputBarFocused(false))

            if not v1 then
                a1:_unfocusGamepadFromTopBar()
            else
                a1:_focusGamepadToTopBar()
            end

            a1:_logExperienceMenuGamepadExposure()
            LogGamepadOpenExperienceControlsMenu(v1)

            if PlayerListManager:GetIsModal() and PlayerListManager:GetVisibility() then
                PlayerListManager:SetVisibility(false)
            end

            return Enum.ContextActionResult.Sink
        end
    end

    return Enum.ContextActionResult.Pass
end

function u265:_toggleUiSelector(a2, a3, a4)
    -- Line: 381
    -- upvalues: FFlagEnableUISelector (val), u129 (val), FFlagEnableConsoleExpControls (val), UserInputService (val)
    -- upvalues: GamepadService (val), GuiService (val), GetUiSelectorSignalStore (val)
    if FFlagEnableUISelector and u129 and not self:_focusToastNotification(a3) then
        local v1

        if not FFlagEnableConsoleExpControls and a3 == Enum.UserInputState.End then
            if UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.ButtonSelect) then
                return Enum.ContextActionResult.Pass
            end

            if not GamepadService.GamepadCursorEnabled and GuiService.SelectedObject == nil then
                v1 = GetUiSelectorSignalStore(false)

                if v1.getVisibility(false) then
                    v1.setVisibility(false)
                    return Enum.ContextActionResult.Sink
                end

                if self:_isTopBarFocused() then
                    return Enum.ContextActionResult.Pass
                end

                v1.setVisibility(true)

                return Enum.ContextActionResult.Sink
            end

            GamepadService:DisableGamepadCursor()

            GuiService.SelectedObject = nil

            return Enum.ContextActionResult.Sink
        end

        if FFlagEnableConsoleExpControls
            and a3 == Enum.UserInputState.Begin
            and not UserInputService:GamepadSupports(UserInputService:GetLastInputType(), Enum.KeyCode.ButtonSelect) then
            if not GamepadService.GamepadCursorEnabled and GuiService.SelectedObject == nil then
                v1 = GetUiSelectorSignalStore(false)

                if v1.getVisibility(false) then
                    v1.setVisibility(false)
                    return Enum.ContextActionResult.Sink
                end

                if self:_isTopBarFocused() then
                    return Enum.ContextActionResult.Pass
                end

                v1.setVisibility(true)

                return Enum.ContextActionResult.Sink
            end

            GamepadService:DisableGamepadCursor()

            GuiService.SelectedObject = nil

            return Enum.ContextActionResult.Sink
        end
    end

    return Enum.ContextActionResult.Pass
end

function u265:_toggleUnibarMenu()
    -- Line: 409
    -- upvalues: FFlagEnableConsoleExpControls (val), Service (val), LogGamepadOpenExperienceControlsMenu (val)
    local v1 = self._chromeFocused:get()

    if not v1 then
        if not FFlagEnableConsoleExpControls then
            Service:enableFocusNav()
        else
            self:_focusGamepadToTopBar()
        end
    elseif not FFlagEnableConsoleExpControls then
        Service:disableFocusNav()
    else
        self:_unfocusGamepadFromTopBar()
    end

    self:_logExperienceMenuGamepadExposure()
    LogGamepadOpenExperienceControlsMenu(v1)
end

function u265._focusGamepadToTopBar(a1) -- Line: 428; upvalues: FocusUtils (val)
    FocusUtils.FocusOnChrome()
end

function u265._unfocusGamepadFromTopBar(a1)
    -- Line: 432
    -- upvalues: FocusUtils (val), FFlagConsoleChatUseChromeFocusUtils (val), u224 (val), GuiService (val)
    FocusUtils.FocusOffChrome(function()
        -- Line: 433
        -- upvalues: FFlagConsoleChatUseChromeFocusUtils (upval), u224 (upval), GuiService (upval)
        if FFlagConsoleChatUseChromeFocusUtils and u224.getChatInputBarFocused(false) then
            u224.unfocusChatInputBar()
        end

        GuiService.SelectedCoreObject = nil
    end)
end

function u265:_focusToastNotification(a2) -- Line: 441; upvalues: u239 (ref), ToastNotificationConstants (val)
    local function buttonHoldTime() -- Line: 442; upvalues: self (val)
        return tick() - self._lastMenuButtonPress
    end

    local Visible = false

    if u239 ~= nil then
        Visible = u239.Visible
    end

    if a2 == Enum.UserInputState.Begin then
        self._lastMenuButtonPress = tick()
        return false
    end

    local v1 = false

    if a2 == Enum.UserInputState.End then
        v1 = Visible
            and tick() - self._lastMenuButtonPress
                < ToastNotificationConstants.MenuButtonPressHoldTime
    end

    return v1
end

function u265:_logExperienceMenuGamepadExposure()
    -- Line: 457
    -- upvalues: FFlagExperienceMenuGamepadExposureEnabled (val), IXPServiceWrapper (val), AppUserLayers (val)
    if FFlagExperienceMenuGamepadExposureEnabled and not self._loggedExperienceMenuGamepadExposure then
        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.ExperienceMenuGamepadExposureLayer)

        self._loggedExperienceMenuGamepadExposure = true
    end
end

function u265._bindSelf(a1, a2) -- Line: 464; types: a1: table, a2: function
    return function(...) -- Line: 465; upvalues: a2 (val), a1 (val)
        return a2(a1, ...)
    end
end

if FFlagEnableConsoleExpControls then
    return (u265.new())
end

return u265