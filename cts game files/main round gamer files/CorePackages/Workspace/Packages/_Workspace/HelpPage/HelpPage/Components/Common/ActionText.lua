-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Common.ActionText
-- Decompile time: 4.05 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Text = (require(Parent.Foundation)).Text
local escapeRichText = require(Parent_2.Utils.escapeRichText)
local useLocalizedLabels = require(Parent_2.Hooks.useLocalizedLabels)

return (React.memo(function(a1)
    -- Line: 25
    -- upvalues: useLocalizedLabels (val), escapeRichText (val), React (val), Text (val)
    -- types: a1: table
    local v1, v2
    local actionLabels = a1.actionLabels
    local v3 = {}

    for i, v in ipairs(actionLabels) do
        v2 = tostring(i)
        v3[v2] = v.label
    end

    local v4 = useLocalizedLabels(v3)
    local v5 = {}
    local v6 = a1

    for i2, i3 in ipairs(actionLabels) do
        v1 = escapeRichText(v4[tostring(i2)])

        if i3.disabled then
            v1 = "<font transparency=\"0.5\">" .. v1 .. "</font>"
        end

        table.insert(v5, v1)
    end

    local v7 = {
        ["size-full-0 auto-y text-wrap"] = true,
        ["text-label-small"] = v6.textVariant == "label-small",
        ["text-title-large"] = v6.textVariant ~= "label-small",
    }
    local createElement = React.createElement
    v2 = {RichText = true, tag = v7, Text = table.concat(v5, " / ")}
    local textXAlignment = v6.textXAlignment or Enum.TextXAlignment.Center
    v2.TextXAlignment = textXAlignment
    v2.LayoutOrder = v6.LayoutOrder
    v2.testId = v6.testId

    return createElement(Text, v2)
end))