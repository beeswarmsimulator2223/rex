-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Components.SignUpBirthdayField
-- Decompile time: 2.26 ms

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local formatBoldRichText = (require(Parent.AuthCommon)).Utils.formatBoldRichText
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local InputLabel = Foundation.InputLabel
local InputLabelSize = Foundation.Enums.InputLabelSize
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), React (val), View (val), InputLabel (val), formatBoldRichText (val)
    -- upvalues: InputLabelSize (val), Text (val), Icon (val), IconName (val), IconSize (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = false

    if a1.text ~= nil then
        v2 = a1.text ~= ""
    end

    local createElement = React.createElement
    local v3 = {
        tag = "col gap-small size-full-0 auto-y",
        LayoutOrder = a1.LayoutOrder,
        ref = a1.containerRef,
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {isRequired = true, LayoutOrder = 1}
    local label = if not a1.isLabelBold then a1.label else formatBoldRichText(a1.label)
    v5.Text = label
    v5.RichText = a1.isLabelBold
    v5.size = InputLabelSize.Medium
    v4.Label = createElement_2(InputLabel, v5)
    local createElement_3 = React.createElement
    v5 = {
        LayoutOrder = 2,
        testId = "--auth-signup-birthday-field",
        tag = {
            ["row align-y-center gap-small size-full-1200 padding-x-medium stroke-standard radius-medium"] = true,
            ["stroke-system-emphasis"] = a1.isFocused == true,
            ["stroke-emphasis"] = a1.isFocused ~= true,
        },
        onActivated = a1.onActivated,
        ref = a1.buttonRef,
    }
    local v6 = {}
    local createElement_4 = React.createElement
    local v7 = {LayoutOrder = 1}
    local text = if not v2 then a1.placeholder else a1.text
    v7.Text = text
    v7.tag = {
        ["grow auto-xy text-body-large text-align-x-left"] = true,
        ["content-emphasis"] = v2,
        ["content-default"] = not v2,
    }
    v6.Text = createElement_4(Text, v7)
    v6.CalendarIcon = React.createElement(
        Icon,
        {
            LayoutOrder = 2,
            name = IconName.Calendar,
            size = IconSize.Large,
            style = v1.Color.Content.Emphasis,
        }
    )
    v4.Field = createElement_3(View, v5, v6)

    return createElement(View, v3, v4)
end