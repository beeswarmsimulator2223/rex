-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarCompatibility.CompatibilityHelperText.CompatibilityHelperTextView
-- Decompile time: 2.35 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance

return function(a1)
    -- Line: 20
    -- upvalues: React (val), Foundation (val), IconName (val), IconSize (val), StateLayerAffordance (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "row gap-small size-full-0 auto-y padding-x-xlarge padding-y-small",
            testId = "avatar-workshop-compatibility-helper-text",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Icon = React.createElement(
                Foundation.Icon,
                {
                    tag = "content-emphasis",
                    LayoutOrder = 1,
                    name = IconName.CircleI,
                    size = IconSize.Small,
                }
            ),
            Body = React.createElement(
                Foundation.View,
                {tag = "col fill size-0-0 auto-y padding-right-medium", LayoutOrder = 2},
                {
                    Message = React.createElement(
                        Foundation.Text,
                        {
                            tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-default",
                            RichText = true,
                            testId = "avatar-workshop-compatibility-view-details",
                            LayoutOrder = 1,
                            Text = a1.message,
                            stateLayer = {affordance = StateLayerAffordance.None},
                            onActivated = a1.onViewDetails,
                        }
                    ),
                }
            ),
        }
    )
end