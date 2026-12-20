-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.VRComfortAutoToggleEntry
-- Decompile time: 3.05 ms

local CorePackages = game:GetService("CorePackages")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local ToggleEntry = require(script.Parent.ToggleEntry)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local PropertyChangedSignal = UserGameSettings:GetPropertyChangedSignal("VRComfortSetting")
local v1 = Roact.PureComponent:extend("VRComfortAutoToggleEntry")
v1.validateProps = t.strictInterface({
    customValueKey = t.string,
    derivedValueKey = t.string,
    labelKey = t.string,
    LayoutOrder = t.integer,
    checkedValue = t.optional(t.any),
})
v1.defaultProps = {checkedValue = true}

function v1.init(a1, a2) -- Line: 45; upvalues: UserGameSettings (val), SendAnalytics (val), Constants (val)
    a1.derivedValueChangeEvent = UserGameSettings:GetPropertyChangedSignal(a2.derivedValueKey)
    a1:setState({
        checked = UserGameSettings[a2.derivedValueKey] == a2.checkedValue,
        vrComfortSetting = UserGameSettings.VRComfortSetting,
    })

    function a1.onExternalChange() -- Line: 53; upvalues: UserGameSettings (upval), a2 (val), a1 (val)
        a1:setState({checked = UserGameSettings[a2.derivedValueKey] == a2.checkedValue})
    end

    function a1.onToggled()
        -- Line: 60
        -- upvalues: a1 (val), UserGameSettings (upval), a2 (val), SendAnalytics (upval), Constants (upval)
        if a1.state.vrComfortSetting == Enum.VRComfortSetting.Custom then
            if not (UserGameSettings[a2.customValueKey] == a2.checkedValue) then
                UserGameSettings[a2.customValueKey] = a2.checkedValue
            else
                UserGameSettings[a2.customValueKey] = not a2.checkedValue
            end

            SendAnalytics(
                Constants.AnalyticsSettingsChangeName,
                nil,
                {},
                true
            )
        end
    end
end

function v1.render(a1)
    -- Line: 73
    -- upvalues: Roact (val), ToggleEntry (val), ExternalEventConnection (val), PropertyChangedSignal (val)
    -- upvalues: UserGameSettings (val)
    local props = a1.props
    return Roact.createFragment({
        Toggle = Roact.createElement(
            ToggleEntry,
            {
                checked = a1.state.checked,
                labelKey = props.labelKey,
                LayoutOrder = props.LayoutOrder,
                onToggled = a1.onToggled,
                isDisabled = a1.state.vrComfortSetting ~= Enum.VRComfortSetting.Custom,
            }
        ),
        DerivedValueListener = Roact.createElement(
            ExternalEventConnection,
            {event = a1.derivedValueChangeEvent, callback = a1.onExternalChange}
        ),
        VRComfortSettingListener = Roact.createElement(
            ExternalEventConnection,
            {
                event = PropertyChangedSignal,
                callback = function() -- Line: 91; upvalues: a1 (val), UserGameSettings (upval)
                    a1:setState({vrComfortSetting = UserGameSettings.VRComfortSetting})
                end,
            }
        ),
    })
end

return v1