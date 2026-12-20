-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Components.ComponentSubtext
-- Decompile time: 1.41 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1) -- Line: 16; upvalues: useTokens (val), React (val), Text (val); types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {tag = "auto-xy", Text = a1.requirementMessage}
    local Muted = if not a1.isOptional then
        v1.Color.System.Alert
    else
        v1.Color.Content.Muted
    v2.textStyle = Muted
    v2.fontStyle = v1.Typography.CaptionMedium
    v2.Visible = if a1.isOptional then true else if a1.isErrorState then true else false
    v2.LayoutOrder = a1.layoutOrder

    return createElement(Text, v2)
end)