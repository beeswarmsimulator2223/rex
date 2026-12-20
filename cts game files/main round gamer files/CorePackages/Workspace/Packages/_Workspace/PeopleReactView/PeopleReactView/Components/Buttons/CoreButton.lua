-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.Buttons.CoreButton
-- Decompile time: 8.33 ms

local Parent = script:FindFirstAncestor("PeopleReactView").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState

return function(a1)
    -- Line: 30
    -- upvalues: useTokens (val), useSignalState (val), Signals (val), React (val), View (val), Icon (val)
    -- upvalues: IconSize (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local u11 = useSignalState(a1.animatedIcon or Signals.createSignal(""))
    local u21 = useSignalState(a1.buttonState or Signals.createSignal(false))
    local useMemo = React.useMemo
    local v2 = {u21, a1.icon}
    local u29 = useMemo(
        function() -- Line: 36; upvalues: a1 (val), u21 (val)
            if a1.icon.off and a1.buttonState then
                return u21 and a1.icon.off or a1.icon.on
            end

            return a1.icon.on
        end,
        v2
    )
    local v3 = {u11, u29}
    local v4 = React.useMemo(
        function() -- Line: 46; upvalues: a1 (val), u11 (val), u29 (val)
            if a1.animatedIcon then
                return u11
            end

            return u29
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {
        tag = "size-0-1200 flex-x-fill grow radius-medium padding-x-small align-y-center row gap-xsmall bg-surface-200",
        onActivated = a1.onActivated,
        LayoutOrder = a1.LayoutOrder,
        ref = a1.onMount,
    }
    local v6 = {}
    local createElement_2 = React.createElement
    local v7 = {}
    local createElement_3 = React.createElement
    local v8 = {name = v4}
    local Large = if not a1.isNewIcon then IconSize.Medium else IconSize.Large
    v8.size = Large
    v7.Icon = createElement_3(Icon, v8)
    v6.IconContainer = createElement_2(
        View,
        {tag = "size-1100 align-y-center align-x-center row", LayoutOrder = 1},
        v7
    )
    v6.Text = React.createElement(
        Text,
        {
            tag = "text-label-medium size-full text-align-x-left",
            LayoutOrder = 2,
            Text = a1.text,
            textStyle = {Color3 = v1.Color.Content.Default.Color3},
            TextTruncate = Enum.TextTruncate.SplitWord,
        }
    )

    return createElement(View, v5, v6)
end