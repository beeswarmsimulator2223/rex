-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.MainPage
-- Decompile time: 19.24 ms

local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local ContextualMenu = UIBlox.App.Menu.ContextualMenu
local MenuDirection = UIBlox.App.Menu.MenuDirection
local KeyLabel = UIBlox.App.Menu.KeyLabel
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Parent = script.Parent.Parent
local withLocalization = require(Parent.Localization.withLocalization)
local SetRespawning = require(Parent.Actions.SetRespawning)
local CloseMenu = require(Parent.Thunks.CloseMenu)
local Assets = require(Parent.Resources.Assets)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local VoiceIndicator = require(RobloxGui.Modules.VoiceChat.Components.VoiceIndicator)
local Constants = require(Parent.Resources.Constants)
local Direction = require(Parent.Enums.Direction)
local PageNavigation = require(script.Parent.PageNavigation)
local GameIconHeader = require(script.Parent.GameIconHeader)
local ZonePortal = require(script.Parent.ZonePortal)
local Flags = Parent.Flags
local u132 = game:DefineFastFlag("TakeAScreenshotOfThis", false)
local u138 = game:DefineFastFlag("ShowContextMenuWhenButtonsArePresent", false)
local u144 = game:DefineFastFlag("UseVRSpecificLeaveButton", false)
local GetFFlagIGMGamepadSelectionHistory = require(Flags.GetFFlagIGMGamepadSelectionHistory)
local Images = UIBlox.App.ImageSet.Images
local FocusHandler = require(script.Parent.Connection.FocusHandler)
local IGMMainPageControllerBar = require(script.Parent.IGMMainPageControllerBar)
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local u168 = {}
u168[Constants.InputType.MouseAndKeyboard] = Enum.KeyCode.R
u168[Constants.InputType.Gamepad] = Enum.KeyCode.ButtonY
local u175 = {}
u175[Constants.InputType.MouseAndKeyboard] = Enum.KeyCode.L
u175[Constants.InputType.Gamepad] = Enum.KeyCode.ButtonX
local v1 = Roact.PureComponent:extend("MainPage")

local function areCapturesAllowed() -- Line: 73; upvalues: VRService (val), u132 (val), CorePackages (val)
    if VRService.VREnabled then
        return false
    end

    if not u132 then
        return true
    end

    return not require(CorePackages.Workspace.Packages.CachedPolicyService):IsSubjectToChinaPolicies()
end

function v1:renderButtonModels(a2, a3)
    -- Line: 85
    -- upvalues: VRService (val), u132 (val), CorePackages (val), Images (val), RunService (val), CoreGui (val)
    -- upvalues: Assets (val), u168 (val)
    local v1 = {}
    local inputType = self.props.inputType

    if (if not VRService.VREnabled then
            if u132 then
                not require(CorePackages.Workspace.Packages.CachedPolicyService):IsSubjectToChinaPolicies()
            else
                true
        else
            false)
        and u132 then
        table.insert(
            v1,
            {
                icon = Images["icons/controls/screenshot"],
                text = a3.screenCapture,
                onActivated = function() -- Line: 99; upvalues: self (val), RunService (upval), CoreGui (upval)
                    self:setState({modalOpen = false})
                    self.props.closeMenu()
                    RunService.RenderStepped:Wait()
                    RunService.RenderStepped:Wait()
                    CoreGui:TakeScreenshot()
                end,
            }
        )
    end

    if self.props.respawnButtonVisible then
        table.insert(
            v1,
            {
                icon = Assets.Images.RespawnIcon,
                text = a3.respawnCharacter,
                onActivated = function() -- Line: 118; upvalues: self (val)
                    self:setState({modalOpen = false})
                    self.props.startRespawning()
                end,
                keyCodeLabel = u168[inputType],
            }
        )
    end

    return v1
end

local strictInterface = t.strictInterface
local v2 = {
    open = t.boolean,
    isMainPageMoreMenuOpen = t.optional(t.boolean),
    respawnButtonVisible = t.boolean,
    startLeavingGame = t.callback,
    startRespawning = t.callback,
    setMainPageMoreMenuOpen = t.optional(t.callback),
    closeMenu = t.callback,
    screenSize = t.Vector2,
    canCaptureFocus = t.optional(t.boolean),
    inputType = t.optional(t.string),
    setFirstItemRef = t.optional(t.callback),
    voiceEnabled = t.optional(t.boolean),
}
v2.currentZone = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.number) or nil
v1.validateProps = strictInterface(v2)

function v1.init(a1) -- Line: 148; upvalues: Roact (val)
    a1.moreMenuFrameRef = nil
    a1.moreMenuFirstItemFrameRef = nil
    a1.moreMenuButtonRef = Roact.createRef()
    a1.mainPageFirstButtonRef = Roact.createRef()

    function a1.setMoreMenuRef(a1_2) -- Line: 154; upvalues: a1 (val)
        a1.moreMenuFrameRef = a1_2
    end

    function a1.setMoreMenuFirstItemRef(a1_2) -- Line: 158; upvalues: a1 (val)
        a1.moreMenuFirstItemFrameRef = a1_2
    end

    a1.state = {modalOpen = false}
end

function v1.getDerivedStateFromProps(a1) -- Line: 169
    if not a1.canCaptureFocus then
        return {modalOpen = false}
    end

    return nil
end

function v1:renderMainPageFocusHandler()
    -- Line: 178
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val), Roact (val), FocusHandler (val), ContextActionService (val)
    -- upvalues: GuiService (val)
    local v1 = self.canGamepadCaptureFocus(self.props)
    local v2 = nil

    if GetFFlagIGMGamepadSelectionHistory() then
        local modalOpen = self.state.modalOpen
        v1 = self.canGamepadCaptureFocus(self.props) and not modalOpen
        v2 = not self.props.open or self.props.currentZone == 0
    end

    local createElement = Roact.createElement
    local v3 = {isFocused = v1, shouldForgetPreviousSelection = v2}
    v3.didFocus = GetFFlagIGMGamepadSelectionHistory()
        and function(a1) -- Line: 193; upvalues: ContextActionService (upval), self (val), GuiService (upval)
            local v1 = ContextActionService
            local ButtonL3 = Enum.KeyCode.ButtonL3

            v1:BindCoreAction(
                "LeftStickTogglesMoreMenuAction",
                function(a1, a2) -- Line: 196; upvalues: self (upval)
                    if a2 ~= Enum.UserInputState.End then
                        return Enum.ContextActionResult.Pass
                    end

                    self:setState({modalOpen = true})

                    return Enum.ContextActionResult.Sink
                end,
                false,
                ButtonL3
            )

            GuiService.SelectedCoreObject = a1 or self.mainPageFirstButtonRef:getValue()
        end
        or function() -- Line: 210; upvalues: ContextActionService (upval), self (val)
            local v1 = ContextActionService
            local ButtonL3 = Enum.KeyCode.ButtonL3

            v1:BindCoreAction(
                "LeftStickTogglesMoreMenuAction",
                function(a1, a2) -- Line: 211; upvalues: self (upval)
                    if a2 ~= Enum.UserInputState.End then
                        return Enum.ContextActionResult.Pass
                    end

                    self:setState({modalOpen = not self.state.modalOpen})

                    return Enum.ContextActionResult.Sink
                end,
                false,
                ButtonL3
            )
        end

    function v3.didBlur() -- Line: 222; upvalues: ContextActionService (upval)
        ContextActionService:UnbindCoreAction("LeftStickTogglesMoreMenuAction")
    end

    return createElement(FocusHandler, v3)
end

function v1:renderMoreMenuFocusHandler()
    -- Line: 228
    -- upvalues: Roact (val), FocusHandler (val), GetFFlagIGMGamepadSelectionHistory (val), ContextActionService (val)
    -- upvalues: GuiService (val)
    return Roact.createElement(
        FocusHandler,
        {
            isFocused = (self.canGamepadCaptureFocus(self.props)) and self.state.modalOpen,
            didFocus = function()
                -- Line: 235
                -- upvalues: self (val), GetFFlagIGMGamepadSelectionHistory (upval), ContextActionService (upval)
                -- upvalues: GuiService (upval)
                local function v1(a1, a2) -- Line: 236; upvalues: self (upval)
                    if a2 ~= Enum.UserInputState.End then
                        return Enum.ContextActionResult.Pass
                    end

                    self:setState({modalOpen = false})

                    return Enum.ContextActionResult.Sink
                end

                if not GetFFlagIGMGamepadSelectionHistory() then
                    ContextActionService:BindCoreAction("CloseMoreMenuAction", v1, false, Enum.KeyCode.ButtonB)
                else
                    ContextActionService:BindCoreAction("CloseMoreMenuAction", v1, false, Enum.KeyCode.ButtonB, Enum.KeyCode.ButtonL3)
                end

                if self.moreMenuFrameRef ~= nil then
                    GuiService:RemoveSelectionGroup("MainPageMoreMenu")
                end

                GuiService:AddSelectionParent("MainPageMoreMenu", self.moreMenuFrameRef)

                GuiService.SelectedCoreObject = self.moreMenuFirstItemFrameRef
            end,
            didBlur = function() -- Line: 271; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("CloseMoreMenuAction")
            end,
        }
    )
end

function v1.render(a1)
    -- Line: 277
    -- upvalues: withFoundationOrUIBloxStyle (val), withLocalization (val), Roact (val), Button (val), ButtonType (val)
    -- upvalues: Assets (val), u138 (val), VRService (val), u144 (val), u175 (val), IGMMainPageControllerBar (val)
    -- upvalues: VoiceIndicator (val), Players (val), default (val), ZonePortal (val), Direction (val)
    -- upvalues: GameIconHeader (val), PageNavigation (val), Constants (val), ContextualMenu (val), MenuDirection (val)
    -- upvalues: KeyLabel (val)
    local u3 = a1.canGamepadCaptureFocus(a1.props)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 280
            return {
                Theme = {
                    BackgroundDefault = {
                        Color = a1.Color.Surface.Surface_0.Color3,
                        Transparency = a1.Color.Surface.Surface_0.Transparency,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 286
            -- upvalues: withLocalization (upval), Roact (upval), Button (upval), ButtonType (upval), a1 (val)
            -- upvalues: Assets (upval), u138 (upval), VRService (upval), u144 (upval), u175 (upval)
            -- upvalues: IGMMainPageControllerBar (upval), u3 (val), VoiceIndicator (upval), Players (upval)
            -- upvalues: default (upval), ZonePortal (upval), Direction (upval), GameIconHeader (upval)
            -- upvalues: PageNavigation (upval), Constants (upval), ContextualMenu (upval), MenuDirection (upval)
            -- upvalues: KeyLabel (upval)
            return withLocalization({
                leaveGame = "CoreScripts.InGameMenu.LeaveGame",
                respawnCharacter = "CoreScripts.InGameMenu.RespawnCharacter",
                screenCapture = "CoreScripts.InGameMenu.Controls.Screenshot",
            })(function(a1_3)
                -- Line: 291
                -- upvalues: Roact (upval), Button (upval), ButtonType (upval), a1 (upval), Assets (upval), a1_2 (val)
                -- upvalues: u138 (upval), VRService (upval), u144 (upval), u175 (upval)
                -- upvalues: IGMMainPageControllerBar (upval), u3 (upval), VoiceIndicator (upval), Players (upval)
                -- upvalues: default (upval), ZonePortal (upval), Direction (upval), GameIconHeader (upval)
                -- upvalues: PageNavigation (upval), Constants (upval), ContextualMenu (upval), MenuDirection (upval)
                -- upvalues: KeyLabel (upval)
                local createElement = Roact.createElement
                local v1 = Button
                local v2 = {
                    buttonType = ButtonType.Secondary,
                    size = UDim2.fromOffset(44, 44),
                    onActivated = function() -- Line: 295; upvalues: a1 (upval)
                        a1:setState({modalOpen = true})
                    end,
                    icon = Assets.Images.MoreActions,
                }
                v2[Roact.Ref] = a1.moreMenuButtonRef
                local v3 = createElement(v1, v2)
                v1 = a1:renderButtonModels(a1_2, a1_3)
                local respawnButtonVisible = a1.props.respawnButtonVisible

                if u138 then
                    respawnButtonVisible = #v1 > 0
                end

                local inputType = a1.props.inputType
                local ButtonX = if not VRService.VREnabled then
                    u175[inputType]
                else
                    if not u144 then u175[inputType] else Enum.KeyCode.ButtonX
                local v4 = if not respawnButtonVisible then 0 else -56
                local modalOpen = a1.state.modalOpen
                local v5 = Roact.createElement(
                    IGMMainPageControllerBar,
                    {canCaptureFocus = u3, isMainPageMoreMenuOpen = modalOpen}
                )
                local v6 = nil

                if a1.props.voiceEnabled then
                    v6 = Roact.createElement(
                        VoiceIndicator,
                        {
                            iconStyle = "MicLight",
                            size = UDim2.fromOffset(44, 44),
                            userId = tostring(Players.LocalPlayer.UserId),
                            onClicked = function() -- Line: 329; upvalues: default (upval)
                                default:ToggleMic("VRInGameMenuMainPage")
                            end,
                        }
                    )
                    v4 = v4 - 56
                end

                local createElement_4 = Roact.createElement
                local v7 = {
                    BorderSizePixel = 0,
                    Text = "",
                    AutoButtonColor = false,
                    Selectable = false,
                    Size = UDim2.new(0, 400, 1, 0),
                    BackgroundColor3 = a1_2.Theme.BackgroundDefault.Color,
                    BackgroundTransparency = a1_2.Theme.BackgroundDefault.Transparency,
                    Visible = a1.props.open,
                }
                local v8 = {MoreMenuFocusHandler = a1:renderMoreMenuFocusHandler()}
                v8.MainPageFocusHandler = not VRService.VREnabled and a1:renderMainPageFocusHandler()
                    or nil
                v8.ControllerBar = v5
                v8.ZonePortal = Roact.createElement(
                    ZonePortal,
                    {targetZone = 0, direction = Direction.Left}
                )
                v8.GameIconHeader = Roact.createElement(GameIconHeader)
                v8.PageNavigation = Roact.createElement(
                    PageNavigation,
                    {
                        Position = UDim2.new(0, Constants.Zone.ContentOffset, 0, 148),
                        mainPageFirstButtonRef = a1.mainPageFirstButtonRef,
                    }
                )
                v8.ContextualMenu = Roact.createElement(
                    ContextualMenu,
                    {
                        closeBackgroundVisible = true,
                        buttonProps = v1,
                        setFrameRef = a1.setMoreMenuRef,
                        setFirstItemRef = a1.setMoreMenuFirstItemRef,
                        open = modalOpen,
                        menuDirection = MenuDirection.Up,
                        openPositionY = UDim.new(1, -84),
                        screenSize = a1.props.screenSize,
                        onDismiss = function() -- Line: 371; upvalues: a1 (upval)
                            a1:setState({modalOpen = false})
                        end,
                    }
                )
                local createElement_8 = Roact.createElement
                local v9 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 84),
                    Position = UDim2.new(0, 0, 1, 0),
                    AnchorPoint = Vector2.new(0, 1),
                }
                local v10 = {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = UDim.new(0, 12),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                        }
                    ),
                }
                v10.Padding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, 24),
                        PaddingBottom = UDim.new(0, 24),
                        PaddingLeft = UDim.new(0, 24),
                        PaddingRight = UDim.new(0, 24),
                    }
                )
                local createElement_11 = Roact.createElement
                local v11 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, v4, 0, 44),
                    Position = UDim2.fromScale(1, 0),
                    AnchorPoint = Vector2.new(1, 0),
                }
                local v12 = {
                    Button = Roact.createElement(
                        Button,
                        {
                            buttonType = ButtonType.PrimarySystem,
                            size = UDim2.new(1, 0, 0, 44),
                            onActivated = a1.props.startLeavingGame,
                            text = a1_3.leaveGame,
                        }
                    ),
                }
                local v13 = ButtonX
                    and Roact.createElement(
                        KeyLabel,
                        {
                            iconThemeKey = "UIDefault",
                            textThemeKey = "SystemPrimaryContent",
                            LayoutOrder = 2,
                            ZIndex = 2,
                            keyCode = ButtonX,
                            AnchorPoint = Vector2.new(1, 0.5),
                            Position = UDim2.new(1, -16, 0.5, 0),
                        }
                    )
                    or nil
                v12.KeyLabel = v13
                v10.LeaveGame = createElement_11("Frame", v11, v12)
                v10.VoiceChatMuteButton = v6
                v10.MoreButton = respawnButtonVisible and v3
                v8.BottomButtons = createElement_8("Frame", v9, v10)

                return createElement_4("TextButton", v7, v8)
            end)
        end
    )
end

function v1.willUnmount(a1) -- Line: 427; upvalues: GuiService (val)
    GuiService:RemoveSelectionGroup("MainPageMoreMenu")
end

function v1.canGamepadCaptureFocus(a1) -- Line: 431; upvalues: Constants (val)
    return a1.canCaptureFocus and a1.inputType == Constants.InputType.Gamepad
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 435
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val), GuiService (val), VRService (val), UserInputService (val)
    local modalOpen_2 = a1.state.modalOpen
    local modalOpen = a3.modalOpen

    if not GetFFlagIGMGamepadSelectionHistory()
        and a1.canGamepadCaptureFocus(a1.props)
        and not modalOpen_2 then
        if modalOpen then
            GuiService.SelectedCoreObject = a1.moreMenuButtonRef:getValue()
        elseif not a1.canGamepadCaptureFocus(a2) then
            GuiService.SelectedCoreObject = a1.mainPageFirstButtonRef:getValue()
        end
    end

    if VRService.VREnabled then
        UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
    end
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 455; upvalues: GetFFlagIGMGamepadSelectionHistory (val), Constants (val)
        local currentZone = nil

        if GetFFlagIGMGamepadSelectionHistory() then
            currentZone = a1.currentZone
        end

        local isMenuOpen = false

        if a1.menuPage == Constants.MainPagePageKey then
            isMenuOpen = a1.isMenuOpen
                and not a1.respawn.dialogOpen and a1.currentZone == 1
        end

        return {
            open = a1.isMenuOpen,
            respawnButtonVisible = a1.respawn.enabled,
            screenSize = a1.screenSize,
            voiceEnabled = a1.voiceState.voiceEnabled,
            canCaptureFocus = isMenuOpen,
            currentZone = currentZone,
            inputType = a1.displayOptions.inputType,
        }
    end,
    function(a1) -- Line: 478; upvalues: SetCurrentPage (val), Constants (val), SetRespawning (val), CloseMenu (val)
        return {
            startLeavingGame = function() -- Line: 480; upvalues: a1 (val), SetCurrentPage (upval), Constants (upval)
                a1(SetCurrentPage(Constants.LeaveGamePromptPageKey))
            end,
            startRespawning = function() -- Line: 483; upvalues: a1 (val), SetRespawning (upval)
                a1(SetRespawning(true))
            end,
            closeMenu = function() -- Line: 486; upvalues: a1 (val), CloseMenu (upval)
                a1(CloseMenu)
            end,
        }
    end
)(v1)