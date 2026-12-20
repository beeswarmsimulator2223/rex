-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.GrayBadge
-- Decompile time: 0.77 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local View = Foundation.View
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 19
    -- upvalues: React (val), View (val), Icon (val), IconSize (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center gap-xsmall size-600 auto-x padding-x-small radius-circle bg-shift-300",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Icon = if not a1.iconName then
                nil
            else
                React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        tag = "content-emphasis",
                        name = a1.iconName,
                        size = IconSize.XSmall,
                    }
                ),
            Text = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy text-caption-small text-align-x-center content-emphasis",
                    Text = a1.Text,
                }
            ),
        }
    )
end