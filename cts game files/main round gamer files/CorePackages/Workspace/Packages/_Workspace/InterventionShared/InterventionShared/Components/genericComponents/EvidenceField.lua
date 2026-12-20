-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Components.genericComponents.EvidenceField
-- Decompile time: 1.26 ms

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text

return React.memo(function(a1) -- Line: 26; upvalues: React (val), View (val), Text (val); types: a1: table
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y col", LayoutOrder = a1.layoutOrder},
        {
            Label = React.createElement(
                Text,
                {
                    tag = "auto-xy text-title-medium text-align-x-left text-wrap content-emphasis",
                    LayoutOrder = 1,
                    Text = ("%*%*"):format(a1.fieldLabel, if a1.hasColon == nil then ":" else if not a1.hasColon then "" else ":"),
                }
            ),
            Value = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium text-align-x-left text-wrap",
                    LayoutOrder = 2,
                    Text = a1.fieldValue,
                }
            ),
        }
    )
end)