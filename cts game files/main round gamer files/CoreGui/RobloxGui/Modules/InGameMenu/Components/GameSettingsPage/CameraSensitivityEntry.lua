-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.CameraSensitivityEntry
-- Decompile time: 4.23 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local u17 = {}
local PropertyChangedSignal = UserGameSettings:GetPropertyChangedSignal("GamepadCameraSensitivity")
local PropertyChangedSignal_2 = UserGameSettings:GetPropertyChangedSignal("MouseSensitivity")
local PropertyChangedSignal_3 = UserGameSettings:GetPropertyChangedSignal("MouseSensitivityFirstPerson")
u17[1] = PropertyChangedSignal
u17[2] = PropertyChangedSignal_2
u17[3] = PropertyChangedSignal_3
u17[4] = UserGameSettings:GetPropertyChangedSignal("MouseSensitivityThirdPerson")
local Parent = script.Parent.Parent.Parent
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local SliderEntry = require(script.Parent.SliderEntry)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)

local function guiToEngineSensitivity(a1) -- Line: 30
    return (math.clamp(if not (a1 <= 5) then 0.6 * a1 - 2 else 0.198 * a1 + 0.01, 0, 10))
end

local function engineToGuiSensitivity(a1) -- Line: 41
    return (math.clamp((math.floor((if not (a1 <= 1) then (a1 + 2) / 0.6 else (a1 - 0.01) / 0.198) / 0.01 + 0.5)) * 0.01, 0, 10))
end

local v1 = Roact.PureComponent:extend("CameraSensitivityEntry")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    canCaptureFocus = t.optional(t.boolean),
    isMenuOpen = t.optional(t.boolean),
})

function v1.init(a1) -- Line: 62; upvalues: UserGameSettings (val)
    function a1.onSensitivityChanged() -- Line: 63; upvalues: a1 (val), UserGameSettings (upval)
        a1:setState({engineSensitivity = UserGameSettings.MouseSensitivityFirstPerson.X})
    end

    a1.onSensitivityChanged()
end

function v1.render(a1)
    -- Line: 73
    -- upvalues: Roact (val), SliderEntry (val), UserGameSettings (val), SendAnalytics (val), Constants (val), u17 (val)
    -- upvalues: ExternalEventConnection (val)
    local v1
    local v2 = {}
    local createElement = Roact.createElement
    local v3 = {
        labelKey = "CoreScripts.InGameMenu.GameSettings.CameraSensitivity",
        min = 0,
        max = 10,
        stepInterval = 1,
        keyboardInputStepInterval = 0.01,
        LayoutOrder = a1.props.LayoutOrder,
    }
    local engineSensitivity = a1.state.engineSensitivity
    v3.value = math.clamp((math.floor((if not (engineSensitivity <= 1) then (engineSensitivity + 2) / 0.6 else (engineSensitivity - 0.01) / 0.198) / 0.01 + 0.5)) * 0.01, 0, 10)

    function v3.valueChanged(a1)
        -- Line: 84
        -- upvalues: UserGameSettings (upval), SendAnalytics (upval), Constants (upval)
        local v1 = math.clamp(if not (a1 <= 5) then 0.6 * a1 - 2 else 0.198 * a1 + 0.01, 0, 10)
        local v2 = Vector2.new(v1, v1)
        UserGameSettings.MouseSensitivityFirstPerson = v2
        UserGameSettings.MouseSensitivityThirdPerson = v2

        SendAnalytics(
            Constants.AnalyticsSettingsChangeName,
            nil,
            {},
            true
        )
    end

    v3.canCaptureFocus = a1.props.canCaptureFocus
    v3.isMenuOpen = a1.props.isMenuOpen
    v2.CameraSensitivityMouseSlider = createElement(SliderEntry, v3)

    for i, v in ipairs(u17) do
        v1 = (tostring(v)) .. "CameraSensitivityControlConnection"
        v2[v1] = (Roact.createElement(
            ExternalEventConnection,
            {event = v, callback = a1.onSensitivityChanged}
        ))
    end

    return Roact.createFragment(v2)
end

return v1