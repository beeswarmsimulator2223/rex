-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputLabel.InputLabel
-- Decompile time: 3.62 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Text = require(Foundation.Components.Text)
local React = require(Parent.React)
local Translator = require(Foundation.Utility.Localization.Translator)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)

require(Foundation.Components.Types)

local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local ControlState = require(Foundation.Enums.ControlState)
local InputLabelSize = require(Foundation.Enums.InputLabelSize)

local function labelText(a1, a2)
    -- Line: 43
    -- upvalues: React (val), Translator (val)
    -- types: a1: string, a2: boolean?
    if a2 ~= nil and a2 ~= React.None then
        if a2 then
            return a1 .. " *"
        end

        return (Translator:FormatByKey(
            "CommonUI.Controls.Input.Optional",
            {inputLabel = a1}
        ))
    end

    return a1
end

local u43 = {testId = "--foundation-input-label", size = InputLabelSize.Medium}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 58
        -- upvalues: withDefaults (val), u43 (val), React (val), ControlState (val), Text (val), withCommonProps (val)
        -- upvalues: Translator (val), StateLayerAffordance (val), InputLabelSize (val)
        local u5 = withDefaults(a1, u43)
        local useMemo = React.useMemo
        local v1 = {u5.onHover}
        local v2 = useMemo(
            function() -- Line: 60; upvalues: u5 (val), ControlState (upval)
                if u5.onHover ~= nil then
                    return function(a1) -- Line: 62; upvalues: u5 (upval), ControlState (upval)
                        u5.onHover(a1 == ControlState.Hover)
                    end
                end

                return nil
            end,
            v1
        )
        local createElement = React.createElement
        local v3 = {}
        local Text_2 = u5.Text
        local isRequired = u5.isRequired
        v3.Text = if isRequired == nil or isRequired == React.None then
            Text_2
        else
            if not isRequired then
                Translator:FormatByKey(
                    "CommonUI.Controls.Input.Optional",
                    {inputLabel = Text_2}
                )
            else
                Text_2 .. " *"
        v3.RichText = u5.RichText
        v3.selection = {Selectable = false}
        v3.onActivated = if u5.isDisabled then nil else u5.onActivated
        v3.onStateChanged = if u5.isDisabled then nil else v2
        v3.stateLayer = {affordance = StateLayerAffordance.None}
        v3.textStyle = u5.textStyle
        local v4 = {
            ["size-0 auto-xy text-wrap text-align-x-left text-align-y-top"] = true,
            ["padding-top-xxsmall"] = u5.size ~= InputLabelSize.XSmall,
            ["content-muted"] = u5.isDisabled,
            ["content-emphasis"] = not u5.isDisabled,
        }
        local v5 = true

        if u5.size ~= InputLabelSize.Small then
            v5 = u5.size == InputLabelSize.XSmall
        end

        v4["text-body-small"] = v5
        v4["text-body-medium"] = u5.size == InputLabelSize.Medium
        v4["text-body-large"] = u5.size == InputLabelSize.Large
        v3.tag = v4
        v3.ref = a2

        return createElement(Text, withCommonProps(u5, v3))
    end)
)