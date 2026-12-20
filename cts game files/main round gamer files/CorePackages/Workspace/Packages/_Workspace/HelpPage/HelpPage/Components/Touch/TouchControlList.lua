-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Touch.TouchControlList
-- Decompile time: 3.10 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent_2.Components.Common.ActionText)

local ControlActionRow = require(Parent_2.Components.Common.ControlActionRow)
local TouchControlIcon = require(script.Parent.TouchControlIcon)

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: Foundation (val), React (val), ControlActionRow (val), TouchControlIcon (val)
    -- types: a1: table
    local Size_300, createElement, createElement_2, id, v1, v2
    local v3 = Foundation.Hooks.useTokens()
    local v4 = a1.showIconBackground ~= false
    local v5 = {}
    local v6 = a1

    for i, v in ipairs(a1.controls) do
        id = v.id
        createElement = React.createElement
        v1 = {
            textVariant = v6.textVariant or "label-small",
            actionLabels = {{label = v.label, disabled = v.disabled}},
            layoutOrderReversed = v6.layoutOrderReversed,
            layoutOrder = i,
            iconWidth = v3.Size.Size_500,
            testId = "TouchActionText-" .. v.id,
        }
        createElement_2 = React.createElement
        v2 = {name = v.icon, assetId = v.assetId, diameter = v3.Size.Size_500}
        Size_300 = if not v4 then v3.Size.Size_500 else v3.Size.Size_300
        v2.iconDiameter = Size_300
        v2.disabled = v.disabled
        v2.showBackground = v4
        v2.LayoutOrder = if not v6.layoutOrderReversed then 2 else 1
        v2.testId = "TouchActionIcon-" .. v.id
        v1.icon = createElement_2(TouchControlIcon, v2)
        v5[id] = (createElement(ControlActionRow, v1))
    end

    return React.createElement(
        Foundation.View,
        {tag = "col gap-small size-full-0 auto-y"},
        v5
    )
end)