-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.BuildMaturityBanner.BuildMaturityBanner
-- Decompile time: 6.04 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 18
    -- upvalues: React (val), View (val), Icon (val), IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = "col size-full-0 auto-y padding-medium radius-medium bg-shift-200",
            testId = "build-maturity-banner",
        },
        {
            Content = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "row align-y-center gap-small size-full-0 auto-y padding-y-xxsmall",
                },
                {
                    Icon = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy content-emphasis",
                            testId = "build-maturity-banner-icon",
                            name = IconName.ShieldCheck,
                            size = IconSize.Small,
                        }
                    ),
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "fill auto-y text-body-small text-wrap text-align-x-left content-emphasis",
                            Text = a1.text,
                        }
                    ),
                }
            ),
        }
    )
end