-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.TextLink
-- Decompile time: 1.78 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ControlState = Foundation.Enums.ControlState
local getIconRichText = Foundation.Utility.getIconRichText
local IconName = Foundation.Enums.IconName
local Text = Foundation.Text

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: React (val), getIconRichText (val), IconName (val), ControlState (val), Text (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local v2 = getIconRichText(IconName.ArrowUpRightFromSquare)
    local v3 = React.useCallback(
        function(a1) -- Line: 25; upvalues: u5 (val), ControlState (upval)
            u5(a1 == ControlState.Hover)
        end,
        {}
    )
    local createElement = React.createElement
    local v4 = {RichText = true}
    local v5 = if not v1 then
        ("%* %*"):format(a1.text, v2)
    else
        ("<u>%*</u> %*"):format(a1.text, v2)
    v4.Text = v5
    v4.onActivated = a1.onActivated
    v4.onStateChanged = v3
    v4.tag = a1.tag or "auto-xy text-body-medium text-wrap text-align-x-left radius-small content-emphasis"
    v4.LayoutOrder = a1.layoutOrder

    return createElement(Text, v4)
end)