-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.NumberInput
-- Decompile time: 1.94 ms

local CorePackages = game:GetService("CorePackages")
local Constants = require(script.Parent.Parent.Constants)
local Roact = require(CorePackages.Packages.Roact)
local v1 = Roact.Component:extend("NumberInput")

function v1.init(a1) -- Line: 18
    a1.state = {Value = a1.props.DefaultValue}
end

function v1.render(a1) -- Line: 26; upvalues: Roact (val), Constants (val)
    local props = a1.props
    local createElement = Roact.createElement
    local v1 = {
        Font = Constants.Font.Log,
        Text = ("%*"):format(a1.state.Value),
        TextColor3 = Constants.Color.Text,
        TextSize = Constants.GeneralFormatting.NumberInputTextSize,
    }
    local TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Center
    v1.TextXAlignment = TextXAlignment
    v1.BackgroundColor3 = Constants.Color.TextBoxGray
    v1.BorderColor3 = Constants.GeneralFormatting.LineColor
    v1.LayoutOrder = props.LayoutOrder
    v1.Size = props.Size
    v1.ClearTextOnFocus = true

    v1[Roact.Event.FocusLost] = function(a1_2) -- Line: 43; upvalues: a1 (val), props (val); types: a1_2: userdata
        local v1 = tonumber(a1_2.Text)

        if v1 ~= nil and v1 == v1 then
            if props.IntegerOnly then
                v1 = math.floor(v1)
            end

            v1 = math.clamp(v1, props.Range.Min, props.Range.Max)
            a1:setState({Value = v1})

            a1_2.Text = ("%*"):format(v1)

            if props.OnNumberInputChanged then
                props.OnNumberInputChanged(v1)
            end

            return
        end

        a1_2.Text = ("%*"):format(a1.state.Value)
    end

    return createElement("TextBox", v1)
end

return v1