-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.TwoPanelLabelWithDivider
-- Decompile time: 2.83 ms

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function(a1) -- Line: 26; upvalues: React (val), Foundation (val); types: a1: table
    local createElement = React.createElement
    local View = Foundation.View
    local v1 = {
        tag = "auto-y size-full-0 padding-top-medium col align-x-left align-y-top gap-small",
        LayoutOrder = a1.LayoutOrder,
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v3 = {
        LeftLabel = React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 1,
                tag = "auto-xy text-title-medium content-default text-align-x-left",
                Text = a1.labelProps.leftLabel,
            }
        ),
    }
    local rightLabel_2 = if type(a1.labelProps.rightLabel) ~= "string" then
        a1.labelProps.rightLabel
    else
        React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-title-medium content-default text-align-x-right",
                Text = a1.labelProps.rightLabel,
            }
        )
    v3.RightLabel = rightLabel_2
    v2.LabelContainer = createElement_2(
        View_2,
        {
            tag = "auto-y size-full-0 row align-x-center align-y-center gap-small flex-x-between",
            LayoutOrder = 1,
        },
        v3
    )
    v2.Divider = if not a1.showDivider then
        nil
    else
        React.createElement(
            Foundation.Divider,
            {
                LayoutOrder = 2,
                Orientation = Enum.FillDirection.Horizontal,
                Size = UDim2.new(1, 0, 0, 1),
            }
        )

    return createElement(View, v1, v2)
end