-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.BasicPage
-- Decompile time: 20.79 ms

local Players = game:GetService("Players")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local GuiService = game:GetService("GuiService")
local CorePackages = game:GetService("CorePackages")
local VRService = game:GetService("VRService")
local RobloxGui = (game:GetService("CoreGui")):WaitForChild("RobloxGui")
local Platform = game:GetService("UserInputService"):GetPlatform()
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local LocalPlayer = Players.LocalPlayer
local PropertyChangedSignal = LocalPlayer:GetPropertyChangedSignal("DevEnableMouseLock")
local PropertyChangedSignal_2 = UserGameSettings:GetPropertyChangedSignal("IsUsingCameraYInverted")
local FocusHandler = require(script.Parent.Parent.Connection.FocusHandler)
local Parent = script.Parent.Parent.Parent
local Divider = require(Parent.Components.Divider)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local Page = require(Parent.Components.Page)
local ThemedTextLabel = require(Parent.Components.ThemedTextLabel)
local withLocalization = require(Parent.Localization.withLocalization)
local Assets = require(Parent.Resources.Assets)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local AutoPropertyToggleEntry = require(script.Parent.AutoPropertyToggleEntry)
local SafetyBubbleModeEntry = require(script.Parent.SafetyBubbleModeEntry)
local u120 = nil

if game:GetEngineFeature("VRMoreComfortSettings") then
    u120 = require(script.Parent.ComfortSettingsEntry)
end

local CameraModeEntry = require(script.Parent.CameraModeEntry)
local CameraSensitivityEntry = require(script.Parent.CameraSensitivityEntry)
local CategoryHeader = require(script.Parent.CategoryHeader)
local DeviceSelectionEntry = require(script.Parent.DeviceSelectionEntry)
local GraphicsQualityEntry = require(script.Parent.GraphicsQualityEntry)
local MovementModeEntry = require(script.Parent.MovementModeEntry)
local ToggleEntry = require(script.Parent.ToggleEntry)
local VolumeEntry = require(script.Parent.VolumeEntry)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local Foundation = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Flags = Parent.Flags
local GetFFlagIGMGamepadSelectionHistory = require(Flags.GetFFlagIGMGamepadSelectionHistory)
local GetFFlagAlwaysShowVRToggle = require(RobloxGui.Modules.Flags.GetFFlagAlwaysShowVRToggle)
local EngineFeature = game:GetEngineFeature("VRMoreComfortSettings")
local PropertyChangedSignal_3 = UserGameSettings:GetPropertyChangedSignal("VREnabled")
local IsVRAppBuild = require(CorePackages.Workspace.Packages.AppCommonLib).IsVRAppBuild
local v1 = Roact.PureComponent:extend("BasicPage")
local strictInterface = t.strictInterface
local v2 = {
    switchToAdvancedPage = t.callback,
    switchToVRComfortSettingsPage = t.callback,
    pageTitle = t.string,
    isMenuOpen = t.boolean,
    currentPage = t.optional(t.string),
    canCaptureFocus = t.optional(t.boolean),
    canGamepadCaptureFocus = t.optional(t.boolean),
    vrService = t.optional(t.union(t.Instance, t.table)),
    isVRAppBuild = t.optional(t.callback),
}
v2.currentZone = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.number) or nil
v1.validateProps = strictInterface(v2)
v1.defaultProps = {vrService = VRService, isVRAppBuild = IsVRAppBuild}
local VREnabled = UserGameSettings.VREnabled

function v1.init(a1) -- Line: 101; upvalues: LocalPlayer (val), UserGameSettings (val), Roact (val)
    a1:setState({
        voiceChatEnabled = false,
        shiftLockEnabled = LocalPlayer.DevEnableMouseLock,
        fullScreenEnabled = UserGameSettings:InFullScreen(),
        invertedCameraEnabled = UserGameSettings.IsUsingCameraYInverted,
        vrActive = a1.props.vrService.VREnabled,
        vrEnabled = UserGameSettings.VREnabled,
    })

    local v1, v2 = Roact.createBinding(UDim2.new(0, 0, 0, 0))
    a1.pageSize = v1
    a1.setPageSize = v2
    a1.cameraModeButton = Roact.createRef()
    a1.volumeButton = Roact.createRef()
end

function v1.didUpdate(a1, a2) -- Line: 117; upvalues: GetFFlagIGMGamepadSelectionHistory (val), GuiService (val)
    if not GetFFlagIGMGamepadSelectionHistory()
        and a1.props.canCaptureFocus
        and a1.props.canGamepadCaptureFocus then
        if a2.canCaptureFocus and a2.canGamepadCaptureFocus then
            return
        end

        if not a1.state.vrActive then
            GuiService.SelectedCoreObject = a1.cameraModeButton:getValue()
            return
        end

        GuiService.SelectedCoreObject = a1.volumeButton:getValue()
    end
end

local function createLayoutOrderGenerator() -- Line: 134
    local u0 = 0
    return function() -- Line: 136; upvalues: u0 (ref)
        u0 = u0 + 1
        return u0
    end
end

function v1:renderWithSelectionCursor(a2)
    -- Line: 142
    -- upvalues: GetFFlagAlwaysShowVRToggle (val), Platform (val), UserGameSettings (val), Roact (val), Page (val)
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val), FocusHandler (val), Constants (val), GuiService (val)
    -- upvalues: CategoryHeader (val), EngineFeature (val), AutoPropertyToggleEntry (val), u120 (ref)
    -- upvalues: withLocalization (val), ThemedTextLabel (val), ImageSetLabel (val), Assets (val), VREnabled (val)
    -- upvalues: SafetyBubbleModeEntry (val), Divider (val), CameraModeEntry (val), CameraSensitivityEntry (val)
    -- upvalues: MovementModeEntry (val), VolumeEntry (val), DeviceSelectionEntry (val), GraphicsQualityEntry (val)
    -- upvalues: ToggleEntry (val), SendAnalytics (val), CursorType (val), ExternalEventConnection (val)
    -- upvalues: PropertyChangedSignal (val), LocalPlayer (val), PropertyChangedSignal_2 (val)
    -- upvalues: PropertyChangedSignal_3 (val)
    local HasEverUsedVR, v1, v2, v3, v4
    local u2 = 0

    local function v5() -- Line: 136; upvalues: u2 (ref)
        u2 = u2 + 1
        return u2
    end

    local voiceChatEnabled = self.state.voiceChatEnabled and not self.props.isVRAppBuild()

    if not GetFFlagAlwaysShowVRToggle() then
        HasEverUsedVR = if self.state.vrActive then
            not self.props.isVRAppBuild()
        else
            UserGameSettings.HasEverUsedVR and not self.props.isVRAppBuild()
    else
        HasEverUsedVR = true

        if Platform ~= Enum.Platform.Windows then
            HasEverUsedVR = Platform == Enum.Platform.UWP
        end
    end

    local createElement = Roact.createElement
    local v6 = {pageTitle = self.props.pageTitle, position = self.props.position}
    local v7 = {}

    if not GetFFlagIGMGamepadSelectionHistory() then
        v4 = nil
    else
        local createElement_2 = Roact.createElement
        v1 = {}
        local canCaptureFocus = self.props.canCaptureFocus
            and self.props.canGamepadCaptureFocus
        v1.isFocused = canCaptureFocus
        v2 = true

        if self.props.currentPage ~= Constants.MainPagePageKey then
            v2 = self.props.currentZone == 0
        end

        v1.shouldForgetPreviousSelection = v2

        function v1.didFocus(a1) -- Line: 157; upvalues: GuiService (upval), self (val)
            if a1 then
                GuiService.SelectedCoreObject = a1
                return
            end

            if not self.state.vrActive then
                GuiService.SelectedCoreObject = self.cameraModeButton:getValue()
                return
            end

            GuiService.SelectedCoreObject = self.volumeButton:getValue()
        end

        v4 = createElement_2(FocusHandler, v1) or nil
    end

    v7.FocusHandler = v4
    local createElement_3 = Roact.createElement
    v1 = {BackgroundTransparency = 1, BorderSizePixel = 0, Selectable = false}
    v1.CanvasSize = self.pageSize
    v1.Position = self.props.position
    v1.Size = UDim2.new(1, 0, 1, 0)
    v2 = {}
    local createElement_4 = Roact.createElement
    local v8 = {
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Top,
    }

    v8[Roact.Change.AbsoluteContentSize] = function(a1) -- Line: 179; upvalues: self (val)
        self.setPageSize(UDim2.new(0, 0, 0, a1.AbsoluteContentSize.Y))
    end

    v2.Layout = createElement_4("UIListLayout", v8)
    v2.VRControlsHeader = if not self.state.vrActive then
        nil
    else
        Roact.createElement(
            CategoryHeader,
            {
                localizationKey = "CoreScripts.InGameMenu.GameSettings.VrControlsTitle",
                LayoutOrder = v5(),
            }
        )
    v2.VignetteEnabled = if EngineFeature or not self.state.vrActive then
        nil
    else
        Roact.createElement(
            AutoPropertyToggleEntry,
            {
                labelKey = "CoreScripts.InGameMenu.GameSettings.VignetteEnabled",
                valueKey = "VignetteEnabled",
                LayoutOrder = v5(),
                instance = UserGameSettings,
            }
        )
    v2.VRSmoothRotationEnabled = if EngineFeature or not self.state.vrActive then
        nil
    else
        Roact.createElement(
            AutoPropertyToggleEntry,
            {
                labelKey = "CoreScripts.InGameMenu.GameSettings.VRSmoothRotationEnabled",
                valueKey = "VRSmoothRotationEnabled",
                LayoutOrder = v5(),
                instance = UserGameSettings,
            }
        )
    v2.VRComfortSettings = if not EngineFeature or not self.state.vrActive then
        nil
    else
        Roact.createElement(
            u120,
            {LayoutOrder = v5()}
        )

    if not EngineFeature or not self.state.vrActive then
        v3 = nil
    else
        local createElement_9 = Roact.createElement
        v8 = {
            LayoutOrder = v5(),
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 54),
            Text = "",
        }
        v8[Roact.Event.Activated] = self.props.switchToVRComfortSettingsPage
        v3 = createElement_9(
            "TextButton",
            v8,
            {
                Text = withLocalization({text = "CoreScripts.InGameMenu.GameSettings.SwitchToVRComfortSettings"})(function(a1)
                    -- Line: 220
                    -- upvalues: Roact (upval), ThemedTextLabel (upval)
                    return Roact.createElement(
                        ThemedTextLabel,
                        {
                            fontKey = "Body",
                            themeKey = "TextDefault",
                            Text = a1.text,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            Size = UDim2.new(1, -96, 1, 0),
                            Position = UDim2.new(0, 24, 0.5, 0),
                            AnchorPoint = Vector2.new(0, 0.5),
                        }
                    )
                end),
                Icon = Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Image = Assets.Images.NavigateForward,
                        Size = UDim2.new(0, 36, 0, 36),
                        Position = UDim2.new(1, -36, 0.5, 0),
                        AnchorPoint = Vector2.new(1, 0.5),
                    }
                ),
            }
        )
    end

    v2.VRComfortSettingsPageButton = v3
    v2.VRMode = if not HasEverUsedVR then
        nil
    else
        Roact.createElement(
            AutoPropertyToggleEntry,
            {
                labelKey = "CoreScripts.InGameMenu.GameSettings.VREnabled",
                valueKey = "VREnabled",
                subtextKey = "CoreScripts.InGameMenu.GameSettings.RestartPending",
                LayoutOrder = v5(),
                instance = UserGameSettings,
                subtextEnabled = self.state.vrEnabled ~= VREnabled,
            }
        )
    v2.VRSafetyBubbleMode = if not self.state.vrActive then
        nil
    else
        Roact.createElement(
            SafetyBubbleModeEntry,
            {LayoutOrder = v5()}
        )
    v2.VRControlsDivider = if not self.state.vrActive then
        nil
    else
        Roact.createElement(
            Divider,
            {LayoutOrder = v5(), Size = UDim2.new(1, -24, 0, 1)}
        )
    v2.CameraHeader = if self.state.vrActive then
        nil
    else
        Roact.createElement(
            CategoryHeader,
            {
                localizationKey = "CoreScripts.InGameMenu.GameSettings.CameraTitle",
                LayoutOrder = v5(),
            }
        )
    v2.CameraMode = not self.state.vrActive
        and Roact.createElement(
            CameraModeEntry,
            {
                LayoutOrder = v5(),
                ButtonRef = self.cameraModeButton,
                canOpen = self.props.canCaptureFocus,
                canCaptureFocus = self.props.canGamepadCaptureFocus,
            }
        )
    v2.InvertedCamera = not self.state.vrActive
        and self.state.invertedCameraEnabled
            and Roact.createElement(
                AutoPropertyToggleEntry,
                {
                    labelKey = "CoreScripts.InGameMenu.GameSettings.InvertedCamera",
                    valueKey = "CameraYInverted",
                    LayoutOrder = v5(),
                    instance = UserGameSettings,
                }
            )
    v3 = not self.state.vrActive

    if v3 then
        local createElement_17 = Roact.createElement
        v8 = {LayoutOrder = v5()}
        local canCaptureFocus_2 = self.props.canCaptureFocus
            and self.props.canGamepadCaptureFocus
        v8.canCaptureFocus = canCaptureFocus_2
        v8.isMenuOpen = self.props.isMenuOpen
        v3 = createElement_17(CameraSensitivityEntry, v8)
    end

    v2.CameraSensitivity = v3
    v2.CameraDivider = if self.state.vrActive then
        nil
    else
        Roact.createElement(
            Divider,
            {LayoutOrder = v5(), Size = UDim2.new(1, -24, 0, 1)}
        )
    v2.ControlsHeader = Roact.createElement(
        CategoryHeader,
        {localizationKey = "CoreScripts.InGameMenu.GameSettings.ControlsAudio", LayoutOrder = v5()}
    )
    v2.ShiftLock = not self.state.vrActive
        and Roact.createElement(
            AutoPropertyToggleEntry,
            {
                labelKey = "CoreScripts.InGameMenu.GameSettings.ShiftLock",
                valueKey = "ControlMode",
                LayoutOrder = v5(),
                instance = UserGameSettings,
                onValue = Enum.ControlMode.MouseLockSwitch,
                offValue = Enum.ControlMode.Classic,
                lockedToOff = not self.state.shiftLockEnabled,
            }
        )
    v2.MovementMode = not self.state.vrActive
        and Roact.createElement(
            MovementModeEntry,
            {
                LayoutOrder = v5(),
                canOpen = self.props.canCaptureFocus,
                canCaptureFocus = self.props.canGamepadCaptureFocus,
            }
        )
    local createElement_22 = Roact.createElement
    v8 = {LayoutOrder = v5(), buttonRef = self.volumeButton}
    local canCaptureFocus_3 = self.props.canCaptureFocus and self.props.canGamepadCaptureFocus
    v8.canCaptureFocus = canCaptureFocus_3
    v8.isMenuOpen = self.props.isMenuOpen
    v2.VolumeEntry = createElement_22(VolumeEntry, v8)
    v2.HapticsToggle = Roact.createElement(
        AutoPropertyToggleEntry,
        {
            labelKey = "Feature.Accessibility.Header.Haptics",
            valueKey = "HapticStrength",
            onValue = 1,
            offValue = 0,
            LayoutOrder = v5(),
            instance = UserGameSettings,
        }
    )
    v2.InputDevice = voiceChatEnabled
        and Roact.createElement(
            DeviceSelectionEntry,
            {
                LayoutOrder = v5(),
                deviceType = DeviceSelectionEntry.DeviceType.Input,
                isMenuOpen = self.props.isMenuOpen,
                canOpen = self.props.canCaptureFocus,
                canCaptureFocus = self.props.canGamepadCaptureFocus,
            }
        )
    v2.OutputDevice = voiceChatEnabled
        and Roact.createElement(
            DeviceSelectionEntry,
            {
                LayoutOrder = v5(),
                deviceType = DeviceSelectionEntry.DeviceType.Output,
                isMenuOpen = self.props.isMenuOpen,
                canOpen = self.props.canCaptureFocus,
                canCaptureFocus = self.props.canGamepadCaptureFocus,
            }
        )
    v2.ControlsDivider = Roact.createElement(
        Divider,
        {LayoutOrder = v5(), Size = UDim2.new(1, -24, 0, 1)}
    )
    v2.GraphicsHeader = Roact.createElement(
        CategoryHeader,
        {localizationKey = "CoreScripts.InGameMenu.GameSettings.GraphicsTitle", LayoutOrder = v5()}
    )
    local createElement_28 = Roact.createElement
    v8 = {LayoutOrder = v5()}
    local canCaptureFocus_4 = self.props.canCaptureFocus and self.props.canGamepadCaptureFocus
    v8.canCaptureFocus = canCaptureFocus_4
    v8.isMenuOpen = self.props.isMenuOpen
    v2.GraphicsQualityEntry = createElement_28(GraphicsQualityEntry, v8)
    v2.FullScreen = not self.state.vrActive
        and Roact.createElement(
            ToggleEntry,
            {
                labelKey = "CoreScripts.InGameMenu.GameSettings.FullScreen",
                LayoutOrder = v5(),
                checked = self.state.fullScreenEnabled,
                onToggled = function() -- Line: 362; upvalues: GuiService (upval), SendAnalytics (upval), Constants (upval)
                    GuiService:ToggleFullscreen()

                    SendAnalytics(
                        Constants.AnalyticsSettingsChangeName,
                        nil,
                        {},
                        true
                    )
                end,
            }
        )
    v2.GraphicsDivider = Roact.createElement(
        Divider,
        {LayoutOrder = v5(), Size = UDim2.new(1, -24, 0, 1)}
    )
    local createElement_31 = Roact.createElement
    v8 = {
        LayoutOrder = v5(),
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 54),
        Text = "",
        SelectionImageObject = a2(CursorType.Square),
    }
    v8[Roact.Event.Activated] = self.props.switchToAdvancedPage
    v2.AdvancedSettings = createElement_31(
        "TextButton",
        v8,
        {
            Text = withLocalization({text = "CoreScripts.InGameMenu.GameSettings.SwitchToAdvancedSettings"})(function(a1)
                -- Line: 381
                -- upvalues: Roact (upval), ThemedTextLabel (upval)
                return Roact.createElement(
                    ThemedTextLabel,
                    {
                        fontKey = "Body",
                        themeKey = "TextDefault",
                        Text = a1.text,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.new(1, -96, 1, 0),
                        Position = UDim2.new(0, 24, 0.5, 0),
                        AnchorPoint = Vector2.new(0, 0.5),
                    }
                )
            end),
            Icon = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Image = Assets.Images.NavigateForward,
                    Size = UDim2.new(0, 36, 0, 36),
                    Position = UDim2.new(1, -36, 0.5, 0),
                    AnchorPoint = Vector2.new(1, 0.5),
                }
            ),
        }
    )
    v2.AdvancedDivider = Roact.createElement(
        Divider,
        {LayoutOrder = v5(), Size = UDim2.new(1, -24, 0, 1)}
    )
    v2.ShiftLockEnabledListener = Roact.createElement(
        ExternalEventConnection,
        {
            event = PropertyChangedSignal,
            callback = function() -- Line: 412; upvalues: self (val), LocalPlayer (upval)
                self:setState({shiftLockEnabled = LocalPlayer.DevEnableMouseLock})
            end,
        }
    )
    v2.FullScreenListener = Roact.createElement(
        ExternalEventConnection,
        {
            event = UserGameSettings.FullscreenChanged,
            callback = function(a1) -- Line: 420; upvalues: self (val), SendAnalytics (upval), Constants (upval)
                self:setState({fullScreenEnabled = a1})

                SendAnalytics(
                    Constants.AnalyticsInGameMenuName,
                    Constants.AnalyticsFullscreenModeName,
                    {enabled = a1}
                )
            end,
        }
    )
    v2.CameraYInvertedListener = Roact.createElement(
        ExternalEventConnection,
        {
            event = PropertyChangedSignal_2,
            callback = function() -- Line: 432; upvalues: self (val), UserGameSettings (upval)
                self:setState({invertedCameraEnabled = UserGameSettings.IsUsingCameraYInverted})
            end,
        }
    )
    v2.VRActiveListener = Roact.createElement(
        ExternalEventConnection,
        {
            event = self.props.vrService:GetPropertyChangedSignal("VREnabled"),
            callback = function() -- Line: 440; upvalues: self (val), UserGameSettings (upval)
                if self.props.vrService.VREnabled then
                    UserGameSettings.HasEverUsedVR = true
                end

                self:setState({vrActive = self.props.vrService.VREnabled})
            end,
        }
    )
    v2.VREnabledListener = Roact.createElement(
        ExternalEventConnection,
        {
            event = PropertyChangedSignal_3,
            callback = function() -- Line: 451; upvalues: self (val), UserGameSettings (upval)
                self:setState({vrEnabled = UserGameSettings.VREnabled})
            end,
        }
    )
    v7.PageContents = createElement_3("ScrollingFrame", v1, v2)

    return createElement(Page, v6, v7)
end

function v1.render(a1) -- Line: 461; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 462; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

function v1.didMount(a1) -- Line: 467; upvalues: RobloxGui (val)
    spawn(function() -- Line: 468; upvalues: RobloxGui (upval), a1 (val)
        ((require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default:asyncInit()):andThen(function()
            -- Line: 473
            -- upvalues: a1 (upval)
            a1:setState({voiceChatEnabled = true})
        end)):catch(function() -- Line: 478
        end)
    end)
end

return (RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 482; upvalues: Constants (val), GetFFlagIGMGamepadSelectionHistory (val)
        local isMenuOpen = false

        if a1.menuPage == "GameSettings" then
            isMenuOpen = a1.isMenuOpen and not a1.respawn.dialogOpen
        end

        local v1 = false

        if a1.displayOptions.inputType == Constants.InputType.Gamepad then
            v1 = a1.currentZone == 1
        end

        local currentZone = nil

        if GetFFlagIGMGamepadSelectionHistory() then
            currentZone = a1.currentZone
        end

        return {
            isMenuOpen = a1.isMenuOpen,
            currentPage = a1.menuPage,
            currentZone = currentZone,
            canCaptureFocus = isMenuOpen,
            canGamepadCaptureFocus = v1,
        }
    end,
    function(a1) -- Line: 500; upvalues: SetCurrentPage (val), Constants (val)
        return {
            switchToAdvancedPage = function() -- Line: 502; upvalues: a1 (val), SetCurrentPage (upval), Constants (upval)
                a1(SetCurrentPage(Constants.advancedSettingsPageKey))
            end,
            switchToVRComfortSettingsPage = function() -- Line: 505; upvalues: a1 (val), SetCurrentPage (upval), Constants (upval)
                a1(SetCurrentPage(Constants.vrComfortSettingsPageKey))
            end,
        }
    end
)(v1))