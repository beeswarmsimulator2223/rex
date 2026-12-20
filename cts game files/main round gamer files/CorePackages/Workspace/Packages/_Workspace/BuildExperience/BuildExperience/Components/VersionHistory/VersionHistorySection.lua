-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.VersionHistorySection
-- Decompile time: 1.46 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text
local View = Foundation.View

return function(a1) -- Line: 17; upvalues: React (val), View (val), Text (val); types: a1: table
    return React.createElement(
        View,
        {tag = "col gap-large size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        {
            Heading = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
                    Text = a1.title,
                    testId = if not a1.testId then nil else ("%*-heading"):format(a1.testId),
                }
            ),
            Content = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "col gap-medium size-full-0 auto-y",
                    testId = if not a1.testId then nil else ("%*-content"):format(a1.testId),
                },
                a1.children
            ),
        }
    )
end