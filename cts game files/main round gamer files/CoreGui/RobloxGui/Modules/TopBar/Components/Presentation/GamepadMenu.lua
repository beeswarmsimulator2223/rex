-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.GamepadMenu
-- Decompile time: 27.66 ms

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local VRService = game:GetService("VRService")
local TextChatService = game:GetService("TextChatService")
local StarterGui = game:GetService("StarterGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Cryo = require(CorePackages.Packages.Cryo)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local AppUserLayers = require(CorePackages.Workspace.Packages.ExperimentLayers).AppUserLayers
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local withStyle = UIBlox.Core.Style.withStyle
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local MenuHeader = require(script.MenuHeader)
local ChatIcon = require(script.ChatIcon)
local MenuCell = require(script.MenuCell)
local QuickMenuControllerBar = require(script.QuickMenuControllerBar)
local MenuNavigationToggleDialog = require(script.MenuNavigationToggleDialog)
local Modules = CoreGui:WaitForChild("RobloxGui").Modules
local TopBar = Modules.TopBar
local TenFootInterface = require(Modules.TenFootInterface)
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Features = if not FFlagEnableNewBackpack then
    nil
else
    require(CorePackages.Workspace.Packages.System).Features
local BackpackScript = if FFlagEnableNewBackpack then nil else require(Modules.BackpackScript)
local EmotesMenuMaster = require(Modules.EmotesMenu.EmotesMenuMaster)
local ChatSelector = require(Modules.ChatSelector)
local PlayerListManager = require(Modules.PlayerList.PlayerListManager)
local isNewInGameMenuEnabled = require(Modules.isNewInGameMenuEnabled)
local InGameMenuConstants = require(Modules.InGameMenuConstants)
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local FFlagTopBarSignalizeScreenSize = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeScreenSize
local Telemetry = require(TopBar:WaitForChild("Telemetry"))
local LogGamepadOpenExperienceControlsMenu = Telemetry.LogGamepadOpenExperienceControlsMenu
local default = Telemetry.GamepadMenuTelemetry.default
local GameSettings = UserSettings().GameSettings
local Actions = script.Parent.Parent.Parent.Actions
local SetGamepadMenuOpen = require(Actions.SetGamepadMenuOpen)
local EnumGamepadMenuOptions = require(script.EnumGamepadMenuOptions)
local u194 = Images["icons/logo/block"]
local u195 = Images["icons/menu/AR"]
local u196 = Images["icons/actions/respawn"]
local u197 = Images["icons/navigation/close"]
local u198 = Images["component_assets/circle_17"]
local u204 = Rect.new(8, 8, 9, 9)
local u211 = Roact.PureComponent:extend("GamepadMenu")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagAddMenuNavigationToggleDialog = SharedFlags.FFlagAddMenuNavigationToggleDialog
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagExperienceMenuGamepadExposureEnabled = SharedFlags.FFlagExperienceMenuGamepadExposureEnabled
local FFlagMountCoreGuiBackpack = require(Modules.Flags.FFlagMountCoreGuiBackpack)
local getFFlagExpChatAlwaysRunTCS = SharedFlags.getFFlagExpChatAlwaysRunTCS
local u225 = nil
local u226 = nil
local u227 = nil

task.spawn(function() -- Line: 109; upvalues: u225 (ref), CoreGui (val), u226 (ref), u227 (ref)
    u225 = CoreGui:WaitForChild("ToastNotification", 3)
    u226 = if u225 == nil then nil else u225:WaitForChild("ToastNotificationWrapper", 3)
    u227 = if u226 == nil then nil else u226:FindFirstChild("Toast", true)
end)

u211.validateProps = t.strictInterface({
    screenSize = if not FFlagTopBarSignalizeScreenSize then t.Vector2 else nil,
    chatVersion = t.optional(t.EnumItem),
    chatEnabled = t.boolean,
    leaderboardEnabled = t.boolean,
    emotesEnabled = t.boolean,
    backpackEnabled = if not FFlagMountCoreGuiBackpack then t.boolean else nil,
    respawnEnabled = t.boolean,
    leaderboardOpen = t.boolean,
    backpackOpen = t.boolean,
    emotesOpen = t.boolean,
    menuOpen = t.boolean,
    topBarEnabled = if not FFlagMountCoreGuiBackpack then nil else t.boolean,
    setGamepadMenuOpen = t.callback,
    isGamepadMenuOpen = t.boolean,
})

function u211.init(a1)
    -- Line: 137
    -- upvalues: FFlagMountCoreGuiBackpack (val), StarterGui (val), FFlagExperienceMenuGamepadExposureEnabled (val)
    -- upvalues: default (val), EnumGamepadMenuOptions (val), ChatSelector (val), u227 (ref), PlayerListManager (val)
    -- upvalues: LogGamepadOpenExperienceControlsMenu (val), u211 (val), GuiService (val)
    -- upvalues: FFlagTopBarSignalizeScreenSize (val), Display (val), Signals (val)
    if not FFlagMountCoreGuiBackpack then
        a1:setState({selectedIndex = 1, menuActions = {}})
    else
        a1:setState({
            selectedIndex = 1,
            menuActions = {},
            mountBackpack = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack),
        })

        StarterGui.CoreGuiChangedSignal:Connect(function(a1_2, a2)
            -- Line: 145
            -- upvalues: a1 (val)
            -- types: a2: boolean
            if a1_2 == Enum.CoreGuiType.Backpack or a1_2 == Enum.CoreGuiType.All then
                a1:setState({mountBackpack = a2})
            end
        end)
    end

    if FFlagExperienceMenuGamepadExposureEnabled then
        a1.loggedExperienceMenuGamepadExposure = false
    end

    a1.boundMenuOpenActions = false
    a1.lastMenuButtonPress = 0

    function a1.toggleChatVisibilityAction(a1_2, a2, a3)
        -- Line: 167
        -- upvalues: a1 (val), default (upval), EnumGamepadMenuOptions (upval), ChatSelector (upval)
        if a2 == Enum.UserInputState.Begin then
            a1.toggleChatVisible()

            default.onOptionSelected({
                usedShortcut = true,
                menuOptionName = EnumGamepadMenuOptions.Chat,
                isToggleOpen = ChatSelector:GetVisibility(),
            })
        end
    end

    function a1.toggleMenuVisibleAction(a1_2, a2, a3)
        -- Line: 178
        -- upvalues: a1 (val), u227 (upval), PlayerListManager (upval), LogGamepadOpenExperienceControlsMenu (upval)
        if a1.props.menuOpen then
            return Enum.ContextActionResult.Pass
        end

        local Visible = false

        if u227 ~= nil then
            Visible = u227.Visible
        end

        if a2 == Enum.UserInputState.Begin then
            a1.lastMenuButtonPress = tick()
            return Enum.ContextActionResult.Pass
        end

        if a2 ~= Enum.UserInputState.End then
            return Enum.ContextActionResult.Pass
        end

        if Visible and not (tick() - a1.lastMenuButtonPress < 1) then
            return Enum.ContextActionResult.Pass
        end

        local v1 = not a1.props.isGamepadMenuOpen

        if v1 and PlayerListManager:GetIsModal() and PlayerListManager:GetVisibility() then
            PlayerListManager:SetVisibility(false)
        end

        a1.props.setGamepadMenuOpen(v1)
        LogGamepadOpenExperienceControlsMenu(v1)
        a1:logExperienceMenuGamepadExposure()

        return Enum.ContextActionResult.Sink
    end

    function a1.closeMenuAction(a1_2, a2, a3) -- Line: 207; upvalues: a1 (val)
        if a2 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        a1.props.setGamepadMenuOpen(false)

        return Enum.ContextActionResult.Sink
    end

    function a1.leaveGameMenuAction(a1_2, a2, a3)
        -- Line: 217
        -- upvalues: u211 (upval), a1 (val), default (upval), EnumGamepadMenuOptions (upval)
        if a2 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        u211.leaveGame()
        a1.props.setGamepadMenuOpen(false)

        default.onOptionSelected({
            usedShortcut = true,
            isToggleOpen = true,
            menuOptionName = EnumGamepadMenuOptions.Leave,
        })

        return Enum.ContextActionResult.Sink
    end

    function a1.respawnMenuAction(a1_2, a2, a3)
        -- Line: 234
        -- upvalues: u211 (upval), a1 (val), default (upval), EnumGamepadMenuOptions (upval)
        if a2 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        u211.respawnCharacter()
        a1.props.setGamepadMenuOpen(false)

        default.onOptionSelected({
            usedShortcut = true,
            isToggleOpen = true,
            menuOptionName = EnumGamepadMenuOptions.Respawn,
        })

        return Enum.ContextActionResult.Sink
    end

    a1.lastThumbStickMove = 0

    function a1.moveSelectionAction(a1_2, a2, a3) -- Line: 253; upvalues: a1 (val)
        if a2 == Enum.UserInputState.Begin then
            if a3.KeyCode == Enum.KeyCode.DPadUp then
                if 1 < a1.state.selectedIndex then
                    a1:setState({selectedIndex = a1.state.selectedIndex - 1})
                end

                return Enum.ContextActionResult.Sink
            end

            if a3.KeyCode ~= Enum.KeyCode.DPadDown then
                return Enum.ContextActionResult.Pass
            end

            if a1.state.selectedIndex < #a1.state.menuActions then
                a1:setState({selectedIndex = a1.state.selectedIndex + 1})
            end

            return Enum.ContextActionResult.Sink
        end

        if a3.KeyCode == Enum.KeyCode.Thumbstick1 then
            if tick() - a1.lastThumbStickMove < 0.15 then
                return Enum.ContextActionResult.Pass
            end

            if 0.8 < a3.Position.Y then
                if 1 < a1.state.selectedIndex then
                    a1:setState({selectedIndex = a1.state.selectedIndex - 1})

                    a1.lastThumbStickMove = tick()
                end

                return Enum.ContextActionResult.Pass
            end

            if a3.Position.Y < -0.8 then
                if a1.state.selectedIndex < #a1.state.menuActions then
                    a1:setState({selectedIndex = a1.state.selectedIndex + 1})

                    a1.lastThumbStickMove = tick()
                end

                return Enum.ContextActionResult.Sink
            end
        end

        return Enum.ContextActionResult.Pass
    end

    function a1.goToTopAction(a1_2, a2, a3) -- Line: 295; upvalues: a1 (val)
        if a2 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        a1:setState({selectedIndex = 1})
    end

    function a1.goToBottomAction(a1_2, a2, a3) -- Line: 305; upvalues: a1 (val)
        if a2 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        a1:setState({selectedIndex = #a1.state.menuActions})
    end

    function a1.activateSelectionAction(a1_2, a2, a3)
        -- Line: 315
        -- upvalues: a1 (val), GuiService (upval), EnumGamepadMenuOptions (upval), PlayerListManager (upval)
        -- upvalues: default (upval)
        if a2 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        local v1 = a1.state.menuActions[a1.state.selectedIndex]
        a1.props.setGamepadMenuOpen(false)
        GuiService:SetMenuIsOpen(false, "GamepadMenu")
        v1.onActivated()

        local function isMenuOptionToggleOpenOnSelect(a1)
            -- Line: 329
            -- upvalues: EnumGamepadMenuOptions (upval), PlayerListManager (upval)
            if a1 == EnumGamepadMenuOptions.Leaderboard then
                return PlayerListManager:GetSetVisible()
            end

            return true
        end

        default.onOptionSelected({
            usedShortcut = false,
            menuOptionName = v1.name,
            isToggleOpen = if v1.name ~= EnumGamepadMenuOptions.Leaderboard then
                true
            else
                PlayerListManager:GetSetVisible(),
        })

        return Enum.ContextActionResult.Sink
    end

    function a1.overlayDismiss() -- Line: 346; upvalues: a1 (val)
        a1.props.setGamepadMenuOpen(false)
    end

    if FFlagTopBarSignalizeScreenSize then
        local getViewportSize = (Display.GetDisplayStore(false)).getViewportSize
        a1.disposeScreenSize = Signals.createEffect(function(a1_2)
            -- Line: 353
            -- upvalues: a1 (val), getViewportSize (val)
            a1:setState({screenSize = getViewportSize(a1_2)})
        end)
    end
end

function u211.openRootMenu()
    -- Line: 361
    -- upvalues: isNewInGameMenuEnabled (val), Modules (val), InGameMenuConstants (val)
    if isNewInGameMenuEnabled() then
        require(Modules.InGameMenuInit).openInGameMenu(InGameMenuConstants.MainPagePageKey)
        return
    end

    ;(require(Modules.Settings.SettingsHub)):SetVisibility(true, nil, nil, true, InGameMenuConstants.AnalyticsMenuOpenTypes.PlayersTriggered)
end

function u211.openUnibarMenu() -- Line: 372; upvalues: Modules (val)
    require(Modules.Chrome.Service):enableFocusNav()
end

function u211.closeUnibarMenu() -- Line: 377; upvalues: Modules (val)
    require(Modules.Chrome.Service):disableFocusNav()
end

function u211.toggleChatVisible() -- Line: 382; upvalues: ChatSelector (val), GameSettings (val)
    ChatSelector:ToggleVisibility()

    GameSettings.ChatVisible = ChatSelector:GetVisibility()
end

function u211.focusChatBar() -- Line: 387; upvalues: ChatSelector (val), GameSettings (val)
    ChatSelector:SetVisible(true)

    GameSettings.ChatVisible = true
    ChatSelector:FocusChatBar()
end

function u211.toggleLeaderboard()
    -- Line: 393
    -- upvalues: isNewInGameMenuEnabled (val), Modules (val), PlayerListManager (val)
    if isNewInGameMenuEnabled() then
        require(Modules.InGameMenuInit).openPlayersPage()
        return
    end

    PlayerListManager:SetVisibility(not (PlayerListManager:GetSetVisible()))
end

function u211.toggleEmotesMenu() -- Line: 403; upvalues: EmotesMenuMaster (val)
    if EmotesMenuMaster:isOpen() then
        EmotesMenuMaster:close()
        return
    end

    EmotesMenuMaster:open()
end

function u211.toggleBackpack()
    -- Line: 411
    -- upvalues: FFlagEnableNewBackpack (val), Features (val), BackpackScript (val)
    if FFlagEnableNewBackpack then
        Features.toggleVisibility(Features.FeatureName.Backpack)
        return
    end

    BackpackScript:OpenClose()
end

function u211.leaveGame()
    -- Line: 419
    -- upvalues: isNewInGameMenuEnabled (val), Modules (val), InGameMenuConstants (val)
    if isNewInGameMenuEnabled() then
        require(Modules.InGameMenuInit).openGameLeavePage()
        return
    end

    local SettingsHub = require(Modules.Settings.SettingsHub)
    SettingsHub:SetVisibility(true, false, SettingsHub.Instance.LeaveGamePage, true, InGameMenuConstants.AnalyticsMenuOpenTypes.GamepadLeaveGame)
end

function u211.respawnCharacter()
    -- Line: 436
    -- upvalues: isNewInGameMenuEnabled (val), Modules (val), InGameMenuConstants (val)
    if isNewInGameMenuEnabled() then
        require(Modules.InGameMenuInit).openCharacterResetPage()
        return
    end

    local SettingsHub = require(Modules.Settings.SettingsHub)
    SettingsHub:SetVisibility(true, false, SettingsHub.Instance.ResetCharacterPage, true, InGameMenuConstants.AnalyticsMenuOpenTypes.GamepadResetCharacter)
end

function u211.shouldShowChatMenuOption(a1, a2)
    -- Line: 452
    -- upvalues: TenFootInterface (val), TextChatService (val), getFFlagExpChatAlwaysRunTCS (val)
    if not TenFootInterface:IsEnabled() then
        return a2
    end

    local v1 = a1 or TextChatService.ChatVersion

    if getFFlagExpChatAlwaysRunTCS() then
        return a2
    end

    return a2 and v1 == Enum.ChatVersion.TextChatService
end

function u211.getMenuActionsFromProps(a1, a2)
    -- Line: 470
    -- upvalues: EnumGamepadMenuOptions (val), u194 (val), u211 (val), ChatIcon (val), Enabled (val), u195 (val)
    -- upvalues: TenFootInterface (val), FFlagMountCoreGuiBackpack (val), u196 (val), u197 (val)
    local v1 = {}
    table.insert(
        v1,
        {
            localizationKey = "CoreScripts.TopBar.Menu",
            name = EnumGamepadMenuOptions.Menu,
            icon = u194,
            onActivated = u211.openRootMenu,
        }
    )

    if u211.shouldShowChatMenuOption(a1.chatVersion, a1.chatEnabled) then
        table.insert(
            v1,
            {
                localizationKey = "CoreScripts.TopBar.Chat",
                name = EnumGamepadMenuOptions.Chat,
                iconComponent = ChatIcon,
                onActivated = u211.focusChatBar,
            }
        )
    end

    if Enabled() then
        table.insert(
            v1,
            {
                localizationKey = "CoreScripts.TopBar.Title.ExperienceControls",
                name = EnumGamepadMenuOptions.Unibar,
                icon = u195,
                onActivated = u211.openUnibarMenu,
            }
        )
    end

    if a1.leaderboardEnabled or TenFootInterface:IsEnabled() then
        table.insert(
            v1,
            {
                localizationKey = "CoreScripts.TopBar.Leaderboard",
                name = EnumGamepadMenuOptions.Leaderboard,
                icon = if not a1.leaderboardOpen then
                    "rbxasset://textures/ui/TopBar/leaderboardOff.png"
                else
                    "rbxasset://textures/ui/TopBar/leaderboardOn.png",
                onActivated = u211.toggleLeaderboard,
            }
        )
    end

    if a1.emotesEnabled then
        table.insert(
            v1,
            {
                localizationKey = "CoreScripts.TopBar.Emotes",
                name = EnumGamepadMenuOptions.Emotes,
                icon = if not a1.emotesOpen then
                    "rbxasset://textures/ui/TopBar/emotesOff.png"
                else
                    "rbxasset://textures/ui/TopBar/emotesOn.png",
                onActivated = u211.toggleEmotesMenu,
            }
        )
    end

    if if not FFlagMountCoreGuiBackpack then
        a1.backpackEnabled
    else
        a1.topBarEnabled and a2.mountBackpack then
        table.insert(
            v1,
            {
                localizationKey = "CoreScripts.TopBar.Inventory",
                name = EnumGamepadMenuOptions.Inventory,
                icon = if not a1.backpackOpen then
                    "rbxasset://textures/ui/TopBar/inventoryOff.png"
                else
                    "rbxasset://textures/ui/TopBar/inventoryOn.png",
                onActivated = u211.toggleBackpack,
            }
        )
    end

    if a1.respawnEnabled then
        table.insert(
            v1,
            {
                localizationKey = "CoreScripts.TopBar.Respawn",
                name = EnumGamepadMenuOptions.Respawn,
                icon = u196,
                onActivated = u211.respawnCharacter,
            }
        )
    end

    table.insert(
        v1,
        {
            localizationKey = "CoreScripts.TopBar.Leave",
            name = EnumGamepadMenuOptions.Leave,
            icon = u197,
            onActivated = u211.leaveGame,
        }
    )

    return v1
end

function u211.getDerivedStateFromProps(a1, a2)
    -- Line: 582
    -- upvalues: FFlagMountCoreGuiBackpack (val), u211 (val), Cryo (val)
    local v1 = if not FFlagMountCoreGuiBackpack then
        u211.getMenuActionsFromProps(a1)
    else
        u211.getMenuActionsFromProps(a1, a2)
    local v2 = a2.selectedIndex or 1

    if #v1 < v2 then
        v2 = #v1
    end

    return Cryo.Dictionary.join(
        a2,
        {selectedIndex = v2, menuActions = v1}
    )
end

function u211.render(a1)
    -- Line: 601
    -- upvalues: withStyle (val), Roact (val), MenuHeader (val), MenuCell (val), FFlagTopBarSignalizeScreenSize (val)
    -- upvalues: QuickMenuControllerBar (val), ImageSetLabel (val), u198 (val), u204 (val), Enabled (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), FFlagAddMenuNavigationToggleDialog (val)
    -- upvalues: MenuNavigationToggleDialog (val)
    return withStyle(function(a1_2)
        -- Line: 602
        -- upvalues: Roact (upval), MenuHeader (upval), a1 (val), MenuCell (upval)
        -- upvalues: FFlagTopBarSignalizeScreenSize (upval), QuickMenuControllerBar (upval), ImageSetLabel (upval)
        -- upvalues: u198 (upval), u204 (upval), Enabled (upval), FFlagEnableConsoleExpControls (upval)
        -- upvalues: FFlagAddMenuNavigationToggleDialog (upval), MenuNavigationToggleDialog (upval)
        local createElement_7, name, v1
        local Theme = a1_2.Theme
        local v2 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        v2.MenuHeader = Roact.createElement(
            MenuHeader,
            {layoutOrder = 1, height = 120}
        )

        for i, v in ipairs(a1.state.menuActions) do
            name = v.name
            createElement_7 = Roact.createElement
            v1 = {
                height = 56,
                layoutOrder = i + 1,
                icon = v.icon,
                iconComponent = v.iconComponent,
                localizationKey = v.localizationKey,
                hasDivider = i ~= #a1.state.menuActions,
                isSelected = i == a1.state.selectedIndex,
            }
            v2[name] = (createElement_7(MenuCell, v1))
        end

        local v3 = #a1.state.menuActions * 56 + 120
        local v4 = 1
        local screenSize = if not FFlagTopBarSignalizeScreenSize then
            a1.props.screenSize
        else
            a1.state.screenSize

        if screenSize.Y * 0.75 < v3 then
            v4 = screenSize.Y * 0.75 / v3
        end

        if screenSize.X * 0.75 < 336 then
            local v5 = screenSize.X * 0.75 / 336

            if v5 < v4 then
                v4 = v5
            end
        end

        if v4 < 1 then
            v2.UIScale = Roact.createElement(
                "UIScale",
                {Scale = v4}
            )
        end

        local isGamepadMenuOpen = a1.props.isGamepadMenuOpen
        local v6 = nil

        if isGamepadMenuOpen then
            v6 = Roact.createElement(
                QuickMenuControllerBar,
                {
                    chatMenuEnabled = a1.shouldShowChatMenuOption(a1.props.chatVersion, a1.props.chatEnabled),
                }
            )
        end

        local v7 = {
            Menu = Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Image = u198,
                    SliceCenter = u204,
                    ScaleType = Enum.ScaleType.Slice,
                    ImageTransparency = Theme.BackgroundUIContrast.Transparency,
                    ImageColor3 = Theme.BackgroundUIContrast.Color,
                    Size = UDim2.fromOffset(336, v3),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                },
                v2
            ),
            ControllerBar = v6,
        }
        v7.MenuNavigationToggleDialog = if Enabled()
            or FFlagEnableConsoleExpControls or not FFlagAddMenuNavigationToggleDialog then
            nil
        else
            Roact.createElement(
                MenuNavigationToggleDialog,
                {Position = UDim2.fromScale(0.5, 0.1)}
            )
        local createElement_6 = Roact.createElement
        v1 = {
            Visible = isGamepadMenuOpen,
            Text = "",
            BackgroundTransparency = Theme.Overlay.Transparency,
            BackgroundColor3 = Theme.Overlay.Color,
            Size = UDim2.fromScale(1, 1),
            BorderSizePixel = 0,
            ZIndex = 10,
        }
        v1[Roact.Event.Activated] = a1.overlayDismiss

        return createElement_6("TextButton", v1, v7)
    end)
end

function u211.didMount(a1) -- Line: 699; upvalues: VRService (val), ContextActionService (val)
    if not VRService.VREnabled then
        ContextActionService:BindCoreAction("TopBarGamepadToggleGamepadMenu", a1.toggleMenuVisibleAction, false, Enum.KeyCode.ButtonStart)
    end
end

function u211:bindMenuOpenActions() -- Line: 710; upvalues: ContextActionService (val)
    self.boundMenuOpenActions = true
    local Gamepad1 = Enum.UserInputType.Gamepad1

    ContextActionService:BindCoreAction(
        "TopBarGamepadFreezeController",
        function() -- Line: 715
        end,
        false,
        Gamepad1
    )

    ContextActionService:BindCoreAction("TopBarGamepadCloseMenu", self.closeMenuAction, false, Enum.KeyCode.ButtonB)
    ContextActionService:BindCoreAction("TopBarGamepadLeaveGame", self.leaveGameMenuAction, false, Enum.KeyCode.ButtonX)
    ContextActionService:BindCoreAction("TopBarGamepadRespawnAction", self.respawnMenuAction, false, Enum.KeyCode.ButtonY)
    ContextActionService:BindCoreAction("TopBarGamepadActivateSelection", self.activateSelectionAction, false, Enum.KeyCode.ButtonA)
    ContextActionService:BindCoreAction("TopBarGamepadMoveSelection", self.moveSelectionAction, false, Enum.KeyCode.Thumbstick1, Enum.KeyCode.DPadUp, Enum.KeyCode.DPadDown)
    ContextActionService:BindCoreAction("TopBarGamepadMoveSelectionTop", self.goToTopAction, false, Enum.KeyCode.ButtonL2)
    ContextActionService:BindCoreAction("TopBarGamepadMoveSelectionBottom", self.goToBottomAction, false, Enum.KeyCode.ButtonR2)
    ContextActionService:BindCoreAction("TopBarGamepadToggleChatVisibility", self.toggleChatVisibilityAction, false, Enum.KeyCode.ButtonR1)
    ContextActionService:BindCoreAction("TopBarGamepadToggleGamepadMenu", self.toggleMenuVisibleAction, false, Enum.KeyCode.ButtonStart)
end

function u211:unbindMenuOpenActions() -- Line: 755; upvalues: ContextActionService (val)
    self.boundMenuOpenActions = false
    ContextActionService:UnbindCoreAction("TopBarGamepadFreezeController")
    ContextActionService:UnbindCoreAction("TopBarGamepadCloseMenu")
    ContextActionService:UnbindCoreAction("TopBarGamepadActivateSelection")
    ContextActionService:UnbindCoreAction("TopBarGamepadLeaveGame")
    ContextActionService:UnbindCoreAction("TopBarGamepadRespawnAction")
    ContextActionService:UnbindCoreAction("TopBarGamepadMoveSelection")
    ContextActionService:UnbindCoreAction("TopBarGamepadMoveSelectionTop")
    ContextActionService:UnbindCoreAction("TopBarGamepadMoveSelectionBottom")
    ContextActionService:UnbindCoreAction("TopBarGamepadToggleChatVisibility")
end

function u211:unbindAllActions() -- Line: 769; upvalues: ContextActionService (val)
    if self.boundMenuOpenActions then
        self:unbindMenuOpenActions()
    end

    ContextActionService:UnbindCoreAction("TopBarGamepadToggleGamepadMenu")
end

function u211.didUpdate(a1, a2, a3) -- Line: 777; upvalues: GuiService (val), Enabled (val), u211 (val)
    local v1 = a2.isGamepadMenuOpen ~= a1.props.isGamepadMenuOpen
    local isGamepadMenuOpen = a1.props.isGamepadMenuOpen

    if v1 then
        if not isGamepadMenuOpen then
            a1:unbindMenuOpenActions()
            GuiService:SetMenuIsOpen(false, "GamepadMenu")
        else
            a1:bindMenuOpenActions()

            if a1.state.selectedIndex ~= 1 then
                a1:setState({selectedIndex = 1})
            end

            a1.savedSelectedCoreObject = GuiService.SelectedCoreObject
            GuiService.SelectedCoreObject = nil
            a1.savedSelectedObject = GuiService.SelectedObject
            GuiService.SelectedObject = nil

            GuiService:SetMenuIsOpen(true, "GamepadMenu")

            if Enabled() then
                u211.closeUnibarMenu()
            end
        end
    end
end

function u211.willUnmount(a1) -- Line: 810; upvalues: FFlagTopBarSignalizeScreenSize (val)
    a1:unbindAllActions()

    if FFlagTopBarSignalizeScreenSize then
        a1.disposeScreenSize()
    end
end

function u211:logExperienceMenuGamepadExposure()
    -- Line: 818
    -- upvalues: FFlagExperienceMenuGamepadExposureEnabled (val), IXPServiceWrapper (val), AppUserLayers (val)
    if FFlagExperienceMenuGamepadExposureEnabled and not self.loggedExperienceMenuGamepadExposure then
        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.ExperienceMenuGamepadExposureLayer)

        self.loggedExperienceMenuGamepadExposure = true
    end
end

return (RoactRodux.UNSTABLE_connect2(
    function(a1)
        -- Line: 825
        -- upvalues: FFlagTopBarSignalizeScreenSize (val), VRService (val), FFlagMountCoreGuiBackpack (val)
        local topbarEnabled = a1.displayOptions.topbarEnabled
        local v1 = {
            screenSize = if not FFlagTopBarSignalizeScreenSize then a1.displayOptions.screenSize else nil,
        }
        local v2 = a1.coreGuiEnabled[Enum.CoreGuiType.Chat]
            and topbarEnabled and not VRService.VREnabled
        v1.chatEnabled = v2
        v1.leaderboardEnabled = a1.coreGuiEnabled[Enum.CoreGuiType.PlayerList]
            and topbarEnabled
        local emotesEnabled = a1.moreMenu.emotesEnabled
            and a1.coreGuiEnabled[Enum.CoreGuiType.EmotesMenu] and topbarEnabled
        v1.emotesEnabled = emotesEnabled
        v1.backpackEnabled = if not FFlagMountCoreGuiBackpack then
            a1.coreGuiEnabled[Enum.CoreGuiType.Backpack] and topbarEnabled
        else
            nil
        v1.respawnEnabled = a1.respawn.enabled
        v1.topBarEnabled = if not FFlagMountCoreGuiBackpack then nil else topbarEnabled
        v1.leaderboardOpen = a1.moreMenu.leaderboardOpen
        v1.backpackOpen = a1.moreMenu.backpackOpen
        v1.emotesOpen = a1.moreMenu.emotesOpen
        v1.menuOpen = a1.displayOptions.menuOpen
        v1.isGamepadMenuOpen = a1.displayOptions.isGamepadMenuOpen

        return v1
    end,
    function(a1) -- Line: 851; upvalues: SetGamepadMenuOpen (val)
        return {
            setGamepadMenuOpen = function(a1_2) -- Line: 853; upvalues: a1 (val), SetGamepadMenuOpen (upval)
                return a1(SetGamepadMenuOpen(a1_2))
            end,
        }
    end
)(u211))