-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.CameraModeEntry
-- Decompile time: 8.12 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local PropertyChangedSignal = UserGameSettings:GetPropertyChangedSignal("ComputerCameraMovementMode")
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
    [Enum.ComputerCameraMovementMode.Classic] = "CoreScripts.InGameMenu.GameSettings.CameraModeClassic",
    [Enum.ComputerCameraMovementMode.Follow] = "CoreScripts.InGameMenu.GameSettings.CameraModeFollow",
    [Enum.ComputerCameraMovementMode.Default] = "CoreScripts.InGameMenu.GameSettings.Default",
    [Enum.ComputerCameraMovementMode.CameraToggle] = "CoreScripts.InGameMenu.GameSettings.CameraModeCameraToggle",
}
local v1 = Roact.PureComponent:extend("CameraModeEntry")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    canOpen = t.optional(t.boolean),
    canCaptureFocus = t.optional(t.boolean),
    ButtonRef = t.optional(t.union(t.callback, t.table)),
})
v1.defaultProps = {canOpen = true}

function v1.init(a1) -- Line: 52; upvalues: UserGameSettings (val), u37 (val), LocalPlayer (val)
    local v1 = {selectedComputerMode = UserGameSettings.ComputerCameraMovementMode}
    v1.computerOptions = u37 and u37:GetRegisteredComputerCameraMovementModes() or {}
    v1.developerComputerMode = LocalPlayer.DevComputerCameraMode

    a1:setState(v1)
end

function v1.render(a1)
    -- Line: 60
    -- upvalues: Roact (val), ExternalEventConnection (val), PropertyChangedSignal (val), UserGameSettings (val)
    -- upvalues: u37 (val), PropertyChangedSignal_2 (val), LocalPlayer (val), u82 (val), InputLabel (val)
    -- upvalues: withLocalization (val), DropDownSelection (val), SendAnalytics (val), Constants (val)
    -- upvalues: DeveloperLockLabel (val)
    local v1 = {
        ComputerCameraMovementModeListener = Roact.createElement(
            ExternalEventConnection,
            {
                event = PropertyChangedSignal,
                callback = function() -- Line: 66; upvalues: a1 (val), UserGameSettings (upval)
                    a1:setState({selectedComputerMode = UserGameSettings.ComputerCameraMovementMode})
                end,
            }
        ),
    }
    v1.ComputerCameraMovementModeRegisteredListener = u37
        and Roact.createElement(
            ExternalEventConnection,
            {
                event = u37.ComputerCameraMovementModeRegistered,
                callback = function() -- Line: 75; upvalues: a1 (val), u37 (upval)
                    a1:setState({computerOptions = u37:GetRegisteredComputerCameraMovementModes()})
                end,
            }
        )
    v1.LocalPlayerComputerMovementMode = Roact.createElement(
        ExternalEventConnection,
        {
            event = PropertyChangedSignal_2,
            callback = function() -- Line: 83; upvalues: a1 (val), LocalPlayer (upval)
                a1:setState({developerComputerMode = LocalPlayer.DevComputerCameraMode})
            end,
        }
    )

    if #a1.state.computerOptions == 0 then
        return Roact.createFragment(v1)
    end

    local u159 = a1.state.developerComputerMode
        ~= Enum.DevComputerCameraMovementMode.UserChoice
    local u79 = {}
    local u78 = 0

    if not u159 then
        for i, v in ipairs(a1.state.computerOptions) do
            u79[i] = u82[v]
            assert(u79[i] ~= nil, "Camera movement mode " .. v.Name .. " has no localization key")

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
            localizationKey = "CoreScripts.InGameMenu.GameSettings.CameraMode",
            Size = UDim2.new(1, 0, 0, 56),
            Position = UDim2.new(0, 0, 0, 0),
            AnchorPoint = Vector2.new(0, 0),
        }
    )
    v3.Dropdown = withLocalization({placeholder = u159 and u82[a1.state.developerComputerMode] or nil})(function(a1_2)
        -- Line: 128
        -- upvalues: Roact (upval), DropDownSelection (upval), u79 (val), u78 (ref), a1 (val), u159 (val)
        -- upvalues: UserGameSettings (upval), SendAnalytics (upval), Constants (upval)
        return Roact.createElement(
            DropDownSelection,
            {
                localize = true,
                selectionParentName = "cameraModeDropdown",
                Size = UDim2.new(1, 0, 0, 44),
                Position = UDim2.new(0, 0, 0, 56),
                selections = u79,
                selectedIndex = u78,
                placeHolderText = a1.state.developerComputerMode.Name,
                enabled = not u159,
                selectionChanged = function(a1_2)
                    -- Line: 137
                    -- upvalues: UserGameSettings (upval), a1 (upval), SendAnalytics (upval), Constants (upval)
                    UserGameSettings.ComputerCameraMovementMode = a1.state.computerOptions[a1_2]
                    SendAnalytics(
                        Constants.AnalyticsSettingsChangeName,
                        nil,
                        {},
                        true
                    )
                end,
                canOpen = a1.props.canOpen,
                canCaptureFocus = a1.props.canCaptureFocus,
                ButtonRef = a1.props.ButtonRef,
            }
        )
    end)
    local v4 = u159
        and Roact.createElement(
            DeveloperLockLabel,
            {
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, 0, 1, 0),
                Size = UDim2.new(1, -72, 0.25, 0),
            }
        )
    v3.LockedLabel = v4
    v1.CameraModeEntrySelector = createElement_4("Frame", v2, v3)

    return (Roact.createFragment(v1))
end

return v1