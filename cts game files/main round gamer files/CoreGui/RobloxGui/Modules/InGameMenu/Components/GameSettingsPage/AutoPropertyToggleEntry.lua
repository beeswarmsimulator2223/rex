-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.AutoPropertyToggleEntry
-- Decompile time: 2.49 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent.Parent
local ExternalEventConnection = require(Parent.Utility.ExternalEventConnection)
local ToggleEntry = require(script.Parent.ToggleEntry)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local Constants = require(Parent.Resources.Constants)
local v1 = Roact.PureComponent:extend("AutoPropertyToggleEntry")
v1.validateProps = t.strictInterface({
    instance = t.Instance,
    valueKey = t.string,
    lockedToOff = t.optional(t.boolean),
    onValue = t.optional(t.any),
    offValue = t.optional(t.any),
    labelKey = t.string,
    LayoutOrder = t.integer,
    subtextEnabled = t.optional(t.boolean),
    subtextKey = t.optional(t.string),
})
v1.defaultProps = {
    onValue = true,
    offValue = false,
    lockedToOff = false,
    subtextEnabled = false,
    subtextKey = "",
}

function v1.init(a1, a2) -- Line: 37; upvalues: SendAnalytics (val), Constants (val)
    local v1 = a2.instance[a2.valueKey]
    a1.changeEvent = a2.instance:GetPropertyChangedSignal(a2.valueKey)

    a1:setState({checked = not a2.lockedToOff and v1 == a2.onValue})

    function a1.onExternalChange() -- Line: 45; upvalues: a2 (val), a1 (val)
        a1:setState({checked = a2.instance[a2.valueKey] == a2.onValue})
    end

    function a1.onToggled() -- Line: 52; upvalues: a1 (val), a2 (val), SendAnalytics (upval), Constants (upval)
        if a1.props.lockedToOff then
            return
        end

        if not (a2.instance[a2.valueKey] == a2.onValue) then
            a2.instance[a2.valueKey] = a2.onValue
        else
            a2.instance[a2.valueKey] = a2.offValue
        end

        SendAnalytics(
            Constants.AnalyticsSettingsChangeName,
            nil,
            {},
            true
        )
    end
end

function v1.render(a1) -- Line: 69; upvalues: Roact (val), ToggleEntry (val), ExternalEventConnection (val)
    local props = a1.props
    return Roact.createFragment({
        Toggle = Roact.createElement(
            ToggleEntry,
            {
                checked = a1.state.checked,
                lockedToOff = props.lockedToOff,
                labelKey = props.labelKey,
                LayoutOrder = props.LayoutOrder,
                onToggled = a1.onToggled,
                subtextEnabled = props.subtextEnabled,
                subtextKey = props.subtextKey,
            }
        ),
        Listener = Roact.createElement(
            ExternalEventConnection,
            {event = a1.changeEvent, callback = a1.onExternalChange}
        ),
    })
end

return v1