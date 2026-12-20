-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Shortcuts.ConfigureShortcuts
-- Decompile time: 12.21 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local GamepadService = game:GetService("GamepadService")
local GameSettings = UserSettings().GameSettings
local Chrome = script:FindFirstAncestor("Chrome")
local ChromeShared = script:FindFirstAncestor("ChromeShared")
local FocusSelectExpChat = require(ChromeShared.Utility.FocusSelectExpChat)
local Service = require(ChromeShared.Service)
local GuiService = game:GetService("GuiService")
local Constants = require(ChromeShared.Unibar.Constants)
local RespawnUtils = require(Chrome.Integrations.RespawnUtils)
local FocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local u66 = require(CorePackages.Workspace.Packages.ExpChat).Stores.GetFocusNavigationStore(false)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagChromeShortcutAddRespawnLeaveToIEM = SharedFlags.FFlagChromeShortcutAddRespawnLeaveToIEM
local FFlagChromeShortcutRemoveLeaveOnRespawnPage = SharedFlags.FFlagChromeShortcutRemoveLeaveOnRespawnPage
local FFlagChromeShortcutRemoveRespawnOnLeavePage = SharedFlags.FFlagChromeShortcutRemoveRespawnOnLeavePage
local FFlagConsoleChatUseChromeFocusUtils = SharedFlags.FFlagConsoleChatUseChromeFocusUtils
local FFlagChromeShortcutChatOpenKeyboard = SharedFlags.FFlagChromeShortcutChatOpenKeyboard
local FFlagAddSwitchTabHintsToIEM = SharedFlags.FFlagAddSwitchTabHintsToIEM
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local Flags = Chrome.Flags
local FFlagRespawnChromeShortcutTelemetry = require(Flags.FFlagRespawnChromeShortcutTelemetry)
local FFlagLeaveActionChromeShortcutTelemetry = require(Flags.FFlagLeaveActionChromeShortcutTelemetry)
local FFlagLeaveChromeShortcutTelemetry = require(Flags.FFlagLeaveChromeShortcutTelemetry)
local FFlagRespawnActionChromeShortcutTelemetry = require(Flags.FFlagRespawnActionChromeShortcutTelemetry)
local Flags_2 = require(ChromeShared.Flags)
local FFlagRemoveLeaveShortcutFromLeaveConfirm = Flags_2.FFlagRemoveLeaveShortcutFromLeaveConfirm
local FFlagRemoveRespawnShortcutFromRespawnConfirmation = Flags_2.FFlagRemoveRespawnShortcutFromRespawnConfirmation
local ChatSelector = if not FFlagEnableConsoleExpControls then
    nil
else
    require(RobloxGui.Modules.ChatSelector)
local leaveGame = require(RobloxGui.Modules.Settings.leaveGame)
local FFlagLeaveGameButtonKeepsFocusWhileLeaving = require(RobloxGui.Modules.Settings.Flags.FFlagLeaveGameButtonKeepsFocusWhileLeaving)
local PioneerUtils = require(CorePackages.Workspace.Packages.PioneerUtils)
local FFlagPioneerLeaveLogsOut = SharedFlags.FFlagPioneerLeaveLogsOut
local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local getSideSheetVisibility = InExperienceSideSheet.getSideSheetVisibility
local toggleSideSheet = InExperienceSideSheet.toggleSideSheet
local FFlagShowUnibarOnVirtualCursor = SharedFlags.FFlagShowUnibarOnVirtualCursor
local u136 = {keyCode = Enum.KeyCode.ButtonX}

function u136.activated()
    -- Line: 54
    -- upvalues: RobloxGui (val), FFlagLeaveGameButtonKeepsFocusWhileLeaving (val), FFlagPioneerLeaveLogsOut (val)
    -- upvalues: PioneerUtils (val), leaveGame (val), FFlagLeaveActionChromeShortcutTelemetry (val)
    -- upvalues: FFlagLeaveChromeShortcutTelemetry (val), FFlagConsoleChatUseChromeFocusUtils (val), u66 (val)
    -- upvalues: FFlagRespawnChromeShortcutTelemetry (val)
    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
    local LeaveGamePage = SettingsHub.Instance.LeaveGamePage

    local function switchToLeavePage() -- Line: 57; upvalues: SettingsHub (val), LeaveGamePage (val)
        SettingsHub.Instance:SwitchToPage(
            LeaveGamePage,
            true,
            nil,
            nil,
            nil,
            {used_shortcut = true}
        )
    end

    if not SettingsHub:GetVisibility() then
        if FFlagConsoleChatUseChromeFocusUtils and u66.getChatInputBarFocused(false) then
            u66.unfocusChatInputBar()
        end

        if FFlagRespawnChromeShortcutTelemetry then
            SettingsHub:SetVisibility(true)

            SettingsHub.Instance:SwitchToPage(
                LeaveGamePage,
                true,
                nil,
                nil,
                nil,
                {used_shortcut = true}
            )

            return
        end

        SettingsHub:SetVisibility(true, false, LeaveGamePage)

        return
    end

    if SettingsHub.Instance.Pages.CurrentPage ~= LeaveGamePage then
        if FFlagLeaveChromeShortcutTelemetry then
            SettingsHub.Instance:SwitchToPage(
                LeaveGamePage,
                true,
                nil,
                nil,
                nil,
                {used_shortcut = true}
            )
            return
        end

        SettingsHub:SwitchToPage(LeaveGamePage, true)

        return
    end

    local v1 = FFlagLeaveGameButtonKeepsFocusWhileLeaving and LeaveGamePage.ShowLeaving ~= nil

    if v1 and not LeaveGamePage.ShowLeaving(true) then
        return
    end

    if FFlagPioneerLeaveLogsOut and PioneerUtils.isPioneerLaunch() then
        leaveGame(
            false,
            {
                inhibitAppRating = true,
                leaveReason = PioneerUtils.PioneerLeaveReason.Logout,
                telemetryFields = if not FFlagLeaveActionChromeShortcutTelemetry then nil else {used_shortcut = true},
                keepSelection = if not v1 then nil else true,
            }
        )

        if FFlagLeaveGameButtonKeepsFocusWhileLeaving and LeaveGamePage.ShowLeaving then
            LeaveGamePage.ShowLeaving(false)
            return
        end

        return
    end

    if FFlagLeaveActionChromeShortcutTelemetry then
        leaveGame(
            true,
            {
                telemetryFields = {used_shortcut = true},
                keepSelection = if not v1 then nil else true,
            }
        )
        return
    end

    leaveGame(
        true,
        if not v1 then nil else {keepSelection = true}
    )
end

local u144 = {integration = "respawn", keyCode = Enum.KeyCode.ButtonY}

function u144.activated()
    -- Line: 118
    -- upvalues: RobloxGui (val), FFlagRespawnActionChromeShortcutTelemetry (val)
    -- upvalues: FFlagConsoleChatUseChromeFocusUtils (val), u66 (val), FFlagRespawnChromeShortcutTelemetry (val)
    -- upvalues: RespawnUtils (val), Service (val)
    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

    if SettingsHub:GetVisibility()
        and SettingsHub.Instance.Pages.CurrentPage == SettingsHub.Instance.ResetCharacterPage then
        if FFlagRespawnActionChromeShortcutTelemetry then
            SettingsHub.Instance.ResetCharacterPage.ResetFunction({resetTelemetryFields = {used_shortcut = true}})
            return
        end

        SettingsHub.Instance.ResetCharacterPage.ResetFunction()

        return
    end

    if FFlagConsoleChatUseChromeFocusUtils and u66.getChatInputBarFocused(false) then
        u66.unfocusChatInputBar()
    end

    if FFlagRespawnChromeShortcutTelemetry then
        RespawnUtils.respawnPage({usedShortcut = true})
        return
    end

    Service:activate("respawn")
end

local function activateBack()
    -- Line: 150
    -- upvalues: FFlagEnableConsoleExpControls (val), FocusUtils (val), FFlagConsoleChatUseChromeFocusUtils (val)
    -- upvalues: Service (val), RobloxGui (val), GuiService (val), u66 (val)
    local v1 = FFlagEnableConsoleExpControls and FocusUtils.MenuIconSelectedSignal:get()
    local v2 = not FFlagConsoleChatUseChromeFocusUtils or Service:inFocusNav():get()
    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

    if SettingsHub:GetVisibility() then
        SettingsHub.Instance:PopMenu(false, true)

        if not SettingsHub:GetVisibility() then
            Service:selectMenuIcon()
        end

        return Enum.ContextActionResult.Sink
    end

    if not v2 and not v1 then
        if FFlagConsoleChatUseChromeFocusUtils and u66.getChatInputBarFocused(false) then
            FocusUtils.FocusOnChrome(
                function() -- Line: 175; upvalues: u66 (upval)
                    u66.unfocusChatInputBar()
                end,
                "chat"
            )
            return Enum.ContextActionResult.Sink
        end

        return
    end

    local v3 = Service:currentSubMenu():get()

    if not v3 then
        Service:disableFocusNav()
        Service:setShortcutBar(nil)

        GuiService.SelectedCoreObject = nil

        if FFlagEnableConsoleExpControls then
            FocusUtils.MenuIconSelectedSignal:set(false)
        end
    else
        Service:toggleSubMenu(v3)
        Service:setSelected(v3)
    end

    return Enum.ContextActionResult.Sink
end

function registerShortcuts()
    -- Line: 183
    -- upvalues: Service (val), u136 (val), u144 (val), FFlagChromeShortcutAddRespawnLeaveToIEM (val)
    -- upvalues: FFlagChromeShortcutChatOpenKeyboard (val), FFlagEnableConsoleExpControls (val), ChatSelector (val)
    -- upvalues: FFlagConsoleChatUseChromeFocusUtils (val), u66 (val), FocusUtils (val), GameSettings (val)
    -- upvalues: FocusSelectExpChat (val), RobloxGui (val), isSideSheetEnabled (val), getSideSheetVisibility (val)
    -- upvalues: toggleSideSheet (val), activateBack (val), FFlagRemoveLeaveShortcutFromLeaveConfirm (val)
    -- upvalues: FFlagRemoveRespawnShortcutFromRespawnConfirmation (val), GuiService (val), GamepadService (val)
    Service:registerShortcut({
        id = "leave",
        label = "CoreScripts.TopBar.Leave",
        actionName = "UnibarGamepadLeaveGame",
        keyCode = u136.keyCode,
        activated = u136.activated,
    })

    Service:registerShortcut({
        id = "respawn",
        label = "CoreScripts.InGameMenu.QuickActions.Respawn",
        actionName = "UnibarGamepadRespawn",
        keyCode = u144.keyCode,
        integration = u144.integration,
        activated = u144.activated,
    })

    if FFlagChromeShortcutAddRespawnLeaveToIEM then
        Service:registerShortcut({
            id = "leave_in_experience_menu",
            actionName = "IEMGamepadLeaveGame",
            keyCode = u136.keyCode,
            activated = u136.activated,
        })

        Service:registerShortcut({
            id = "respawn_in_experience_menu",
            actionName = "IEMGamepadRespawn",
            keyCode = u144.keyCode,
            integration = u144.integration,
            activated = u144.activated,
        })
    end

    Service:registerShortcut({
        id = "chat",
        label = "CoreScripts.TopBar.Chat",
        integration = "chat",
        actionName = "UnibarGamepadChat",
        keyCode = if not FFlagChromeShortcutChatOpenKeyboard then
            Enum.KeyCode.ButtonR1
        else
            Enum.KeyCode.ButtonL2,
        activated = if not FFlagEnableConsoleExpControls then
            nil
        else
            function()
                -- Line: 229
                -- upvalues: ChatSelector (upval), FFlagChromeShortcutChatOpenKeyboard (upval)
                -- upvalues: FFlagConsoleChatUseChromeFocusUtils (upval), u66 (upval), FocusUtils (upval)
                -- upvalues: GameSettings (upval), FocusSelectExpChat (upval)
                local Visibility = ChatSelector:GetVisibility()

                if not FFlagChromeShortcutChatOpenKeyboard then
                    ChatSelector:SetVisible(not Visibility)

                    if not Visibility then
                        FocusSelectExpChat("chat")
                        return
                    end

                    if FFlagConsoleChatUseChromeFocusUtils and u66.getChatInputBarFocused(false) then
                        FocusUtils.FocusOnChrome(
                            function() -- Line: 255; upvalues: u66 (upval)
                                u66.unfocusChatInputBar()
                            end,
                            "chat"
                        )
                    end

                    return
                end

                if FFlagConsoleChatUseChromeFocusUtils and u66.getChatInputBarFocused(false) then
                    FocusUtils.FocusOnChrome(
                        function() -- Line: 236; upvalues: u66 (upval)
                            u66.unfocusChatInputBar()
                        end,
                        "chat"
                    )

                    ChatSelector:SetVisible(false)

                    GameSettings.ChatVisible = false

                    return
                end

                ChatSelector:SetVisible(true)

                GameSettings.ChatVisible = true
                ChatSelector:FocusChatBar()
                FocusSelectExpChat("chat")
            end,
    })

    Service:registerShortcut({
        id = "tiltMenu",
        label = "CoreScripts.TopBar.Menu",
        actionName = "UnibarGamepadMenu",
        keyCode = Enum.KeyCode.ButtonR2,
        activated = function()
            -- Line: 271
            -- upvalues: RobloxGui (upval), FFlagConsoleChatUseChromeFocusUtils (upval), u66 (upval)
            -- upvalues: isSideSheetEnabled (upval), getSideSheetVisibility (upval), toggleSideSheet (upval)
            local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

            if SettingsHub:GetVisibility() then
                SettingsHub:SetVisibility(false)
                return
            end

            if FFlagConsoleChatUseChromeFocusUtils and u66.getChatInputBarFocused(false) then
                u66.unfocusChatInputBar()
            end

            if not isSideSheetEnabled then
                SettingsHub:SetVisibility(true)
                return
            end

            if getSideSheetVisibility() then
                return
            end

            toggleSideSheet(true)
        end,
    })

    Service:registerShortcut({
        id = "back",
        label = "CoreScripts.TopBar.Back",
        actionName = "UnibarGamepadBack",
        keyCode = Enum.KeyCode.ButtonB,
        displayPriority = if not FFlagEnableConsoleExpControls then nil else -10,
        activated = activateBack,
    })

    if FFlagRemoveLeaveShortcutFromLeaveConfirm or FFlagRemoveRespawnShortcutFromRespawnConfirmation then
        Service:registerShortcut({
            id = "back-invisible",
            actionName = "UnibarGamepadBackInvisible",
            keyCode = Enum.KeyCode.ButtonB,
            activated = activateBack,
        })
    end

    Service:registerShortcut({
        id = "close",
        actionName = "UnibarGamepadClose",
        keyCode = Enum.KeyCode.ButtonStart,
        activated = function() -- Line: 319; upvalues: RobloxGui (upval), Service (upval), GuiService (upval)
            require(RobloxGui.Modules.Settings.SettingsHub):SetVisibility(false)
            Service:disableFocusNav()
            Service:setShortcutBar(nil)

            GuiService.SelectedCoreObject = nil
        end,
    })

    Service:registerShortcut({
        id = "virtualCursor",
        actionName = "VirtualCursorShortcut",
        keyCode = Enum.KeyCode.ButtonSelect,
        activated = function() -- Line: 335; upvalues: Service (upval), GuiService (upval), GamepadService (upval)
            Service:disableFocusNav()
            Service:setShortcutBar(nil)

            GuiService.SelectedCoreObject = nil
            GamepadService.GamepadCursorEnabled = true
        end,
    })

    Service:registerShortcut({
        id = "tiltMenuPreviousTab",
        label = "CoreScripts.InGameMenu.Controls.PreviousTab",
        keyCode = Enum.KeyCode.ButtonL1,
    })

    Service:registerShortcut({
        id = "tiltMenuNextTab",
        label = "CoreScripts.InGameMenu.Controls.NextTab",
        keyCode = Enum.KeyCode.ButtonR1,
    })
end

function configureShortcutBars()
    -- Line: 365
    -- upvalues: Service (val), Constants (val), FFlagShowUnibarOnVirtualCursor (val), FFlagAddSwitchTabHintsToIEM (val)
    -- upvalues: FFlagChromeShortcutAddRespawnLeaveToIEM (val), FFlagChromeShortcutRemoveRespawnOnLeavePage (val)
    -- upvalues: FFlagChromeShortcutRemoveLeaveOnRespawnPage (val), FFlagRemoveLeaveShortcutFromLeaveConfirm (val)
    -- upvalues: FFlagRemoveRespawnShortcutFromRespawnConfirmation (val)
    Service:configureShortcutBar(
        Constants.UNIBAR_SHORTCUTBAR_ID,
        if not FFlagShowUnibarOnVirtualCursor then
            {"leave", "respawn", "chat", "tiltMenu", "back"}
        else
            {"leave", "respawn", "chat", "tiltMenu", "back", "virtualCursor"}
    )

    Service:configureShortcutBar(
        Constants.TILTMENU_SHORTCUTBAR_ID,
        if FFlagAddSwitchTabHintsToIEM then
            {"leave_in_experience_menu", "respawn_in_experience_menu", "back-invisible", "close"}
        else
            if not FFlagChromeShortcutAddRespawnLeaveToIEM then
                {"tiltMenuPreviousTab", "tiltMenuNextTab", "back", "close"}
            else
                {
                    "leave_in_experience_menu",
                    "respawn_in_experience_menu",
                    "tiltMenuPreviousTab",
                    "tiltMenuNextTab",
                    "back",
                    "close",
                }
    )

    if not FFlagChromeShortcutRemoveRespawnOnLeavePage or not FFlagChromeShortcutRemoveLeaveOnRespawnPage then
        Service:configureShortcutBar(
            Constants.TILTMENU_DIALOG_SHORTCUTBAR_ID,
            {"leave", "respawn", "back", "close"}
        )
    end

    if FFlagRemoveLeaveShortcutFromLeaveConfirm then
        Service:configureShortcutBar(
            Constants.TILTMENU_LEAVE_DIALOG_SHORTCUTBAR_ID,
            {"back-invisible", "close"}
        )
    elseif FFlagChromeShortcutRemoveRespawnOnLeavePage then
        Service:configureShortcutBar(
            Constants.TILTMENU_LEAVE_DIALOG_SHORTCUTBAR_ID,
            {"leave", "back", "close"}
        )
    end

    if FFlagRemoveRespawnShortcutFromRespawnConfirmation then
        Service:configureShortcutBar(
            Constants.TILTMENU_RESPAWN_DIALOG_SHORTCUTBAR_ID,
            {"back-invisible", "close"}
        )
        return
    end

    if FFlagChromeShortcutRemoveLeaveOnRespawnPage then
        Service:configureShortcutBar(
            Constants.TILTMENU_RESPAWN_DIALOG_SHORTCUTBAR_ID,
            {"respawn", "back", "close"}
        )
    end
end

return function() -- Line: 423
    registerShortcuts()
    configureShortcutBars()
end