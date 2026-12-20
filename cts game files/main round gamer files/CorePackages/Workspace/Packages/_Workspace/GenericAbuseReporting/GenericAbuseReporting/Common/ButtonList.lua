-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.ButtonList
-- Decompile time: 7.94 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local InputLabel = Foundation.InputLabel
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local ControlState = Foundation.Enums.ControlState
local InputLabelSize = Foundation.Enums.InputLabelSize
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens

local function createButtons(a1, a2, a3, a4, a5)
    -- Line: 30
    -- upvalues: useTokens (val), React (val), ControlState (val), View (val), InputLabel (val), InputLabelSize (val)
    -- upvalues: Icon (val), IconSize (val)
    -- types: a1: table, a3: function, a4: function?, a5: string?
    local Emphasis, createElement, createElement_2, createElement_4, createElement_6, v1, v2, v3, v4, v5, v6, v7, v8,
        v9, v10
    local v11 = useTokens()
    local v12 = {}
    local v13, u208 = React.useState(a5 or "")

    for k, v in pairs(a1) do
        v2, u30 = React.useState(false)
        v5 = {a3, a4, u30}
        v3 = React.useCallback(
            function() -- Line: 43; upvalues: u208 (val), v (val), a3 (val), a4 (val), a2 (val), u30 (val)
                u208(v.value)
                a3(v.value, v.text)

                if a4 then
                    a4(a2[v.value])
                end

                u30(true)
            end,
            v5
        )
        v6 = {u30, v3}
        v4 = React.useCallback(
            function(a1) -- Line: 52; upvalues: ControlState (upval), u30 (val)
                if a1 ~= ControlState.Hover and a1 ~= ControlState.Pressed then
                    u30(false)
                    return
                end

                u30(true)
            end,
            v6
        )
        createElement = React.createElement
        v7 = {}
        createElement_2 = React.createElement
        v9 = {
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, 4),
                    PaddingRight = UDim.new(0, 4),
                    PaddingTop = UDim.new(0, 10),
                    PaddingBottom = UDim.new(0, 10),
                }
            ),
        }
        createElement_4 = React.createElement
        v10 = {Text = v.text}
        Emphasis = if not v2 then
            v11.Color.Content.Default
        else
            v11.Color.Content.Emphasis
        v10.textStyle = Emphasis
        v10.onActivated = v3
        v10.onHover = u30
        v10.size = InputLabelSize.Medium
        v9.Button = createElement_4(InputLabel, v10)
        v9.Icon = if v.value ~= v13 then
            nil
        else
            React.createElement(
                Icon,
                {name = "icons/status/success_small", size = IconSize.Small}
            )
        v7.ButtonContainer = createElement_2(
            View,
            {
                tag = "size-full-0 auto-y radius-medium row flex-between",
                onStateChanged = v4,
                onActivated = v3,
            },
            v9
        )
        createElement_6 = React.createElement
        v8 = {tag = "size-full-0 auto-y"}
        v9 = {Thickness = 0.5, Color = v11.Color.Content.Default.Color3}
        v9.Transparency = not (next(v1, k) == nil)
            and v11.Color.Content.Default.Transparency
            or 1
        v8.stroke = v9
        v7.Divider = createElement_6(View, v8)

        table.insert(
            v12,
            (createElement(
                View,
                {tag = "auto-xy col gap-xsmall padding-bottom-xsmall"},
                v7
            ))
        )
    end

    return v12
end

return function(a1)
    -- Line: 112
    -- upvalues: React (val), Cryo (val), useLocalization (val), createButtons (val), View (val)
    -- types: a1: table
    local v1 = React.useMemo(function() -- Line: 113; upvalues: Cryo (upval), a1 (val)
        return Cryo.Dictionary.map(
            a1.options,
            function(a1) -- Line: 114
                return a1.localizationKey, a1.value
            end
        )
    end)
    local v2 = React.useMemo(function() -- Line: 119; upvalues: Cryo (upval), a1 (val)
        return Cryo.Dictionary.map(
            a1.options,
            function(a1) -- Line: 120
                return a1.descriptionLocalizationKey, a1.value
            end
        )
    end)
    local u11 = useLocalization(v1)

    return React.createElement(
        View,
        {tag = "size-full col"},
        {
            (createButtons(
                React.useMemo(
                    function() -- Line: 128; upvalues: Cryo (upval), a1 (val), u11 (val)
                        return Cryo.List.map(
                            a1.options,
                            function(a1) -- Line: 129; upvalues: u11 (upval)
                                return {text = u11[a1.value] or "", value = a1.value}
                            end
                        )
                    end,
                    {a1.options, u11}
                ),
                useLocalization(v2),
                a1.onSelected,
                a1.setDescription,
                a1.defaultValue
            )),
        }
    )
end