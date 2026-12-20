-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.TurnWorkHeader
-- Decompile time: 1.61 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

return function(a1)
    -- Line: 24
    -- upvalues: Foundation (val), React (val), View (val), StateLayerAffordance (val), Icon (val), IconName (val)
    -- upvalues: IconSize (val), Text (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local createElement = React.createElement
    local v2 = {
        tag = "row align-y-top gap-xsmall size-full-0 auto-y padding-y-xxsmall",
        testId = "ChatTurnBlock.TurnWork.Header",
        LayoutOrder = a1.LayoutOrder,
        ref = a1.summaryRef,
        onActivated = a1.onActivated,
        stateLayer = {affordance = StateLayerAffordance.None},
    }
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {
        LayoutOrder = 1,
        tag = "align-x-center align-y-center",
        Size = UDim2.fromOffset(v1.Size.Size_500, v1.Size.Size_500),
    }
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {testId = "ChatTurnBlock.TurnWork.Header.Chevron"}
    local ChevronLargeDown = if not a1.isExpanded then
        IconName.ChevronLargeRight
    else
        IconName.ChevronLargeDown
    v6.name = ChevronLargeDown
    v6.size = IconSize.XSmall
    v6.style = v1.Color.Content.Muted
    v5.Chevron = createElement_3(Icon, v6)
    v3.Marker = createElement_2(View, v4, v5)
    v3.Label = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-muted",
            testId = "ChatTurnBlock.TurnWork.Header.Label",
            Text = a1.text,
        }
    )

    return createElement(View, v2, v3)
end