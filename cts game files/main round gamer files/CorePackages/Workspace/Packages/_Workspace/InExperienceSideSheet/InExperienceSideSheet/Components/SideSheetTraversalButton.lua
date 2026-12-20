-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.SideSheetTraversalButton
-- Decompile time: 1.56 ms

local Parent = script:FindFirstAncestor("InExperienceSideSheet").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 19
    -- upvalues: React (val), View (val), Icon (val), IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-none size-full-1000 padding-left-xsmall radius-medium",
            testId = "side-sheet-traversal-button",
            LayoutOrder = a1.layoutOrder,
            onActivated = a1.onActivated,
        },
        {
            IconContainer = React.createElement(
                View,
                {tag = "align-x-center align-y-center size-1000", LayoutOrder = 1},
                {
                    Icon = React.createElement(
                        Icon,
                        {name = IconName.ChevronLargeLeft, size = IconSize.Medium}
                    ),
                }
            ),
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "shrink auto-xy padding-x-small text-label-medium text-align-x-left text-truncate-end content-emphasis",
                    Text = a1.text,
                }
            ),
        }
    )
end)