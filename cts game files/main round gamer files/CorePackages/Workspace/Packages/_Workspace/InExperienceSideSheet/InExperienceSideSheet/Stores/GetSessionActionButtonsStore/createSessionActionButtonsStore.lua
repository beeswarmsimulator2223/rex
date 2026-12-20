-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Stores.GetSessionActionButtonsStore.createSessionActionButtonsStore
-- Decompile time: 10.62 ms

local UserInputService = game:GetService("UserInputService")
local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Signals = require(Parent.Signals)
local Responsive = require(Parent.Responsive)
local GetInputModeStore = Responsive.GetInputModeStore
local Input = Responsive.Input
local IconName = require(Parent.Foundation).Enums.IconName
local Enums = require(InExperienceSideSheet.Common.Enums)
local Constants = require(InExperienceSideSheet.Common.Constants)

require(InExperienceSideSheet.Common.Types)

local isPioneerLaunch = require(Parent.PioneerUtils).isPioneerLaunch
local SharedFlags = require(Parent.SharedFlags)
local FFlagPioneerLeaveLogsOut = SharedFlags.FFlagPioneerLeaveLogsOut
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local getPioneerLeaveCopy = require(InExperienceSideSheet.Common.getPioneerLeaveCopy)
local GetSwitchServerStore = require(Parent.SwitchServer).GetSwitchServerStore
local GetActionBindingsStore = require(InExperienceSideSheet.Stores.GetActionBindingsStore)
local Flags = require(InExperienceSideSheet.Flags)
local FFlagPioneerLogoutButtonLabel = Flags.FFlagPioneerLogoutButtonLabel
local FFlagPioneerSwitchServerNextToRespawn = Flags.FFlagPioneerSwitchServerNextToRespawn
local FFlagSideSheetEmphasizeLeave = Flags.FFlagSideSheetEmphasizeLeave
local ButtonWidth = Enums.ButtonWidth
local u64 = {
    ["rbxasset://textures/ui/Controls/DefaultController/ButtonX@2x.png"] = IconName.XboxX,
    ["rbxasset://textures/ui/Controls/DefaultController/ButtonY@2x.png"] = IconName.XboxY,
    ["rbxasset://textures/ui/Controls/XboxController/ButtonX@2x.png"] = IconName.XboxX,
    ["rbxasset://textures/ui/Controls/XboxController/ButtonY@2x.png"] = IconName.XboxY,
    ["rbxasset://textures/ui/Controls/PlayStationController/ButtonSquare@2x.png"] = IconName.PsSquare,
    ["rbxasset://textures/ui/Controls/PlayStationController/ButtonTriangle@2x.png"] = IconName.PsTriagle,
}

local function getIsSwitchServerButtonHidden(a1) -- Line: 52; upvalues: GetSwitchServerStore (val)
    return not GetSwitchServerStore(a1).shouldEnableSwitchServer(a1)
end

local function createRespawnButtonConfig(a1, a2, a3)
    -- Line: 56
    -- upvalues: IconName (val), Enums (val), FFlagShowSwitchServerButton (val), isPioneerLaunch (val)
    -- upvalues: FFlagPioneerSwitchServerNextToRespawn (val), ButtonWidth (val), FFlagSideSheetEmphasizeLeave (val)
    local v1 = {
        name = "RespawnButton",
        label = "CoreScripts.InGameMenu.QuickActions.Respawn",
        keyboardIcon = IconName.SquareTextR,
        gamepadKeyCode = Enum.KeyCode.ButtonY,
        getShortcutIcon = a2,
        setShortcutIcon = a3,
        getOnActivated = a1[Enums.ActionBinding.Respawn].getOnActivated,
        getIsEnabled = a1[Enums.ActionBinding.Respawn].getIsEnabled,
    }
    local Full = if FFlagShowSwitchServerButton then
        ButtonWidth.Half
    else
        if not isPioneerLaunch() then
            ButtonWidth.Full
        else
            if not FFlagPioneerSwitchServerNextToRespawn then ButtonWidth.Full else ButtonWidth.Half
    v1.width = Full
    v1.testId = if not FFlagSideSheetEmphasizeLeave then nil else "--in-experience-side-sheet-button-respawn"

    return v1
end

local function createLeaveButtonConfig(a1, a2, a3, a4, a5)
    -- Line: 78
    -- upvalues: FFlagPioneerLogoutButtonLabel (val), getPioneerLeaveCopy (val), FFlagPioneerLeaveLogsOut (val)
    -- upvalues: Constants (val), IconName (val), Enums (val), FFlagShowSwitchServerButton (val)
    -- upvalues: FFlagPioneerSwitchServerNextToRespawn (val), ButtonWidth (val), FFlagSideSheetEmphasizeLeave (val)
    -- types: a4: boolean, a5: boolean
    local v1 = {
        name = "LeaveButton",
        label = if not FFlagPioneerLogoutButtonLabel then
            if not a4 then
                "CoreScripts.InGameMenu.LeaveGame"
            else
                if FFlagPioneerLeaveLogsOut then
                    "CoreScripts.InGameMenu.LeaveGame"
                else
                    Constants.LocalizationKeys.QuitButton
        else
            getPioneerLeaveCopy.getPioneerLeaveButtonKey(a4),
        keyboardIcon = IconName.SquareTextL,
        gamepadKeyCode = Enum.KeyCode.ButtonX,
        getShortcutIcon = a2,
        setShortcutIcon = a3,
        getOnActivated = a1[Enums.ActionBinding.Leave].getOnActivated,
        getIsEnabled = a1[Enums.ActionBinding.Leave].getIsEnabled,
    }
    local Half = if not a4 then
        ButtonWidth.Full
    else
        if FFlagShowSwitchServerButton then
            ButtonWidth.Full
        else
            if FFlagPioneerSwitchServerNextToRespawn then ButtonWidth.Full else ButtonWidth.Half
    v1.width = Half
    v1.isEmphasized = a5
    v1.testId = if not FFlagSideSheetEmphasizeLeave then nil else "--in-experience-side-sheet-button-leave"

    return v1
end

local function createSwitchServerButtonConfig(a1)
    -- Line: 108
    -- upvalues: Constants (val), Enums (val), getIsSwitchServerButtonHidden (val), ButtonWidth (val)
    -- upvalues: FFlagSideSheetEmphasizeLeave (val)
    return {
        label = "CoreScripts.InGameMenu.PeoplePage.SwitchServer",
        name = Constants.SessionActionButtonNames.SwitchServer,
        getOnActivated = a1[Enums.ActionBinding.SwitchServer].getOnActivated,
        getIsEnabled = a1[Enums.ActionBinding.SwitchServer].getIsEnabled,
        getIsHidden = getIsSwitchServerButtonHidden,
        width = ButtonWidth.Half,
        testId = if not FFlagSideSheetEmphasizeLeave then nil else "--in-experience-side-sheet-button-switch-server",
    }
end

return function()
    -- Line: 120
    -- upvalues: GetActionBindingsStore (val), isPioneerLaunch (val), Signals (val), createLeaveButtonConfig (val)
    -- upvalues: FFlagSideSheetEmphasizeLeave (val), createRespawnButtonConfig (val), FFlagShowSwitchServerButton (val)
    -- upvalues: FFlagPioneerSwitchServerNextToRespawn (val), createSwitchServerButtonConfig (val)
    -- upvalues: GetInputModeStore (val), Input (val), UserInputService (val), u64 (val)
    local sessionActionBindings = GetActionBindingsStore().sessionActionBindings
    local v1 = isPioneerLaunch()
    local v2, v3 = Signals.createSignal(nil)
    local v4, v5 = Signals.createSignal(nil)
    local v6 = createLeaveButtonConfig(sessionActionBindings, v2, v3, v1, FFlagSideSheetEmphasizeLeave)
    local v7 = createRespawnButtonConfig(sessionActionBindings, v4, v5)
    local u27 = {}

    if FFlagShowSwitchServerButton then
        if FFlagSideSheetEmphasizeLeave then
            table.insert(u27, v6)
        end

        table.insert(u27, (createSwitchServerButtonConfig(sessionActionBindings)))
        table.insert(u27, v7)

        if not FFlagSideSheetEmphasizeLeave then
            table.insert(u27, v6)
        end
    elseif not v1 or not FFlagPioneerSwitchServerNextToRespawn then
        if not FFlagSideSheetEmphasizeLeave then
            table.insert(u27, v7)
        else
            table.insert(u27, v6)
        end

        if v1 then
            table.insert(u27, (createSwitchServerButtonConfig(sessionActionBindings)))
        end

        if not FFlagSideSheetEmphasizeLeave then
            table.insert(u27, v6)
        else
            table.insert(u27, v7)
        end
    else
        if FFlagSideSheetEmphasizeLeave then
            table.insert(u27, v6)
        end

        table.insert(u27, (createSwitchServerButtonConfig(sessionActionBindings)))
        table.insert(u27, v7)

        if not FFlagSideSheetEmphasizeLeave then
            table.insert(u27, v6)
        end
    end

    local u95 = nil
    local u100 = Signals.createEffect(function(a1)
        -- Line: 169
        -- upvalues: GetInputModeStore (upval), u95 (ref), Input (upval), u27 (val), UserInputService (upval)
        -- upvalues: u64 (upval)
        local v1 = GetInputModeStore(a1).getLastInputType(a1)

        if u95 then
            u95:Disconnect()
        end

        if v1 == Input.Directional then
            local function setGamepadIcons()
                -- Line: 177
                -- upvalues: u27 (upval), UserInputService (upval), u64 (upval)
                local ImageForKeyCode

                for i, j in u27 do
                    if j.setShortcutIcon and j.gamepadKeyCode then
                        ImageForKeyCode = UserInputService:GetImageForKeyCode(j.gamepadKeyCode)
                        j.setShortcutIcon(u64[ImageForKeyCode])
                    end
                end
            end

            u95 = UserInputService.GamepadConnected:Connect(function(a1) -- Line: 190; upvalues: setGamepadIcons (val)
                setGamepadIcons()
            end)

            setGamepadIcons()

            return
        end

        if v1 ~= Input.Pointer then
            for i, j in u27 do
                if j.setShortcutIcon then
                    j.setShortcutIcon(nil)
                end
            end

            return
        end

        for k, n in u27 do
            if n.keyboardIcon and n.setShortcutIcon then
                n.setShortcutIcon(n.keyboardIcon)
            end
        end
    end)

    return {
        sessionActionButtonConfigs = u27,
        cleanUp = function() -- Line: 210; upvalues: u95 (ref), u100 (val)
            if u95 then
                u95:Disconnect()
            end

            if u100 then
                u100()
            end
        end,
    }
end