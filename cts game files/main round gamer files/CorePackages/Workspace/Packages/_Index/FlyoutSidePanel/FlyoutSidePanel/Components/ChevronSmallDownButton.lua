-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.ChevronSmallDownButton
-- Decompile time: 1.19 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local BuilderIcons = require(Parent.BuilderIcons)
local FFlagEnableFlyoutUncheckedBadge = (require(Parent.SharedFlags)).FFlagEnableFlyoutUncheckedBadge

return function(a1)
    -- Line: 16
    -- upvalues: React (val), Foundation (val), FFlagEnableFlyoutUncheckedBadge (val), BuilderIcons (val)
    -- upvalues: IconSize (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "position-center-right anchor-center-right auto-xy radius-circle bg-action-standard padding-xsmall",
            testId = "--core-ui-flyout-switch-account-chevron",
            onActivated = a1.onActivated,
            LayoutOrder = if not FFlagEnableFlyoutUncheckedBadge then nil else a1.layoutOrder,
        },
        {
            Icon = React.createElement(
                Foundation.Icon,
                {
                    tag = "position-center-center anchor-center-center auto-xy content-emphasis",
                    name = BuilderIcons.Icon.ChevronSmallDown,
                    size = IconSize.Medium,
                }
            ),
        }
    )
end