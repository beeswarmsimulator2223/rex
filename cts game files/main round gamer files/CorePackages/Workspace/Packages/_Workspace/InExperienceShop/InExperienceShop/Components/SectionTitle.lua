-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.SectionTitle
-- Decompile time: 1.64 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 19
    -- upvalues: React (val), View (val), Text (val), Icon (val), IconName (val), IconSize (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = a1.LayoutOrder},
        {
            TitleRow = React.createElement(
                View,
                {
                    tag = "row align-y-center size-full-0 auto-y",
                    LayoutOrder = 1,
                    onActivated = a1.onActivated,
                },
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-heading-small content-emphasis",
                            LayoutOrder = 1,
                            Text = a1.title,
                        }
                    ),
                    Chevron = React.createElement(
                        Icon,
                        {
                            LayoutOrder = 2,
                            name = IconName.ChevronLargeRight,
                            size = IconSize.Small,
                        }
                    ),
                }
            ),
        }
    )
end