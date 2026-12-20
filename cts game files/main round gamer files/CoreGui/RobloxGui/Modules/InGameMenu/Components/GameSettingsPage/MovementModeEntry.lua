-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.MovementModeEntry
-- Decompile time: 6.58 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local PropertyChangedSignal = UserGameSettings:GetPropertyChangedSignal("ComputerMovementMode")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CoreUtility = require(RobloxGui.Modules.CoreUtility)
local LocalPlayer = Players.LocalPlayer
local u37 = CoreUtility.waitForChildOfClass(LocalPlayer, "PlayerScripts")
local PropertyChangedSignal_2 = LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local DropDownSelection = require(Parent.Components.DropDownSelection)
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local InputLabel = require(script.Parent.InputLabel)
local DeveloperLockLabel = require(script.Parent.DeveloperLockLabel)
local withLocalization = require(Parent.Localization.withLocalization)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local u82 = {
    [Enum.ComputerMovementMode.KeyboardMouse] = "CoreScripts.InGameMenu.GameSettings.ComputerMoveModeKeyboardMouse",
    [Enum.ComputerMovementMode.ClickToMove] = "CoreScripts.InGameMenu.GameSettings.ComputerMoveModeClickToMove",
    [Enum.ComputerMovementMode.Default] = "CoreScripts.InGameMenu.GameSettings.Default",
}
local u89 = {
    [Enum.DevComputerMovementMode.KeyboardMouse] = "CoreScripts.InGameMenu.GameSettings.ComputerMoveModeKeyboardMouse",
    [Enum.DevComputerMovementMode.ClickToMove] = "CoreScripts.InGameMenu.GameSettings.ComputerMoveModeClickToMove",
}
local v1 = Roact.PureComponent:extend("MovementModeEntry")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    canOpen = t.optional(t.boolean),
    canCaptureFocus = t.optional(t.boolean),
})
v1.defaultProps = {canOpen = true}

function v1.init(a1) -- Line: 55; upvalues: UserGameSettings (val), u37 (val), LocalPlayer (val)
    local v1 = {selectedComputerMode = UserGameSettings.ComputerMovementMode}
    v1.computerOptions = u37 and u37:GetRegisteredComputerMovementModes() or {}
    v1.developerComputerMode = LocalPlayer.DevComputerMovementMode

    a1:setState(v1)
end

function v1.render(a1)
    -- Line: 63
    -- upvalues: Roact (val), ExternalEventConnection (val), PropertyChangedSignal (val), UserGameSettings (val)
    -- upvalues: u37 (val), PropertyChangedSignal_2 (val), LocalPlayer (val), u82 (val), InputLabel (val)
    -- upvalues: withLocalization (val), u89 (val), DropDownSelection (val), SendAnalytics (val), Constants (val)
    -- upvalues: DeveloperLockLabel (val)
    local v1 = {
        ComputerMovementModeListener = Roact.createElement(
            ExternalEventConnection,
            {
                event = PropertyChangedSignal,
                callback = function() -- Line: 69; upvalues: a1 (val), UserGameSettings (upval)
                    a1:setState({selectedComputerMode = UserGameSettings.ComputerMovementMode})
                end,
            }
        ),
    }
    v1.ComputerMovementModeRegisteredListener = u37
        and Roact.createElement(
            ExternalEventConnection,
            {
                event = u37.ComputerMovementModeRegistered,
                callback = function() -- Line: 77; upvalues: a1 (val), u37 (upval)
                    a1:setState({computerOptions = u37:GetRegisteredComputerMovementModes()})
                end,
            }
        )
    v1.DevComputerMovementMode = Roact.createElement(
        ExternalEventConnection,
        {
            event = PropertyChangedSignal_2,
            callback = function() -- Line: 85; upvalues: a1 (val), LocalPlayer (upval)
                a1:setState({developerComputerMode = LocalPlayer.DevComputerMovementMode})
            end,
        }
    )

    if #a1.state.computerOptions == 0 then
        return Roact.createFragment(v1)
    end

    local u157 = a1.state.developerComputerMode ~= Enum.DevComputerMovementMode.UserChoice
    local u79 = {}
    local u78 = 0

    if not u157 then
        for i, v in ipairs(a1.state.computerOptions) do
            u79[i] = u82[v]
            assert(u79[i] ~= nil, "Movement mode " .. v.Name .. " has no localization key")

            if a1.state.selectedComputerMode.Value == v.Value then
                u78 = i
            end
        end
    end

    local createElement_4 = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        Size = UDim2.new(1, 0, 0, 120),
        LayoutOrder = a1.props.LayoutOrder,
    }
    local v3 = {
        Padding = Roact.createElement(
            "UIPadding",
            {PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 24)}
        ),
    }
    v3.InputLabel = Roact.createElement(
        InputLabel,
        {
            localizationKey = "CoreScripts.InGameMenu.GameSettings.MovementMode",
            Size = UDim2.new(1, 0, 0, 56),
            Position = UDim2.new(0, 0, 0, 0),
            AnchorPoint = Vector2.new(0, 0),
        }
    )
    v3.Dropdown = withLocalization({placeholder = u157 and u89[a1.state.developerComputerMode] or nil})(function(a1_2)
        -- Line: 130
        -- upvalues: Roact (upval), DropDownSelection (upval), u79 (val), u78 (ref), u157 (val), a1 (val)
        -- upvalues: UserGameSettings (upval), SendAnalytics (upval), Constants (upval)
        return Roact.createElement(
            DropDownSelection,
            {
                localize = true,
                selectionParentName = "MovementModeEntryDropdown",
                Size = UDim2.new(1, 0, 0, 44),
                Position = UDim2.new(0, 0, 0, 56),
                selections = u79,
                selectedIndex = u78,
                placeHolderText = a1_2.placeholder,
                enabled = not u157,
                canOpen = a1.props.canOpen,
                canCaptureFocus = a1.props.canCaptureFocus,
                selectionChanged = function(a1_2)
                    -- Line: 142
                    -- upvalues: UserGameSettings (upval), a1 (upval), SendAnalytics (upval), Constants (upval)
                    UserGameSettings.ComputerMovementMode = a1.state.computerOptions[a1_2]
                    SendAnalytics(
                        Constants.AnalyticsSettingsChangeName,
                        nil,
                        {},
                        true
                    )
                end,
            }
        )
    end)
    local v4 = u157
        and Roact.createElement(
            DeveloperLockLabel,
            {
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, 0, 1, 0),
                Size = UDim2.new(1, -72, 0.25, 0),
            }
        )
    v3.LockedLabel = v4
    v1.MovementModeEntrySelector = createElement_4("Frame", v2, v3)

    return (Roact.createFragment(v1))
end

return v1