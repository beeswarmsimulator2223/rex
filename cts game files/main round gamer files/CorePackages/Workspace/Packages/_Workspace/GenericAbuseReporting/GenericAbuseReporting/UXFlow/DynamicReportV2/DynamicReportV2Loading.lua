-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2.DynamicReportV2Loading
-- Decompile time: 3.64 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Radius = Foundation.Enums.Radius
local Sheet = Foundation.Sheet
local Skeleton = Foundation.Skeleton
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 20
    -- upvalues: React (val), Sheet (val), Skeleton (val), Radius (val), View (val)
    -- types: a1: table
    return React.createElement(
        React.Fragment,
        nil,
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true},
                React.createElement(
                    Skeleton,
                    {Size = UDim2.new(1, 0, 0, 24), radius = Radius.Medium}
                )
            ),
            Content = React.createElement(
                Sheet.Content,
                nil,
                React.createElement(
                    View,
                    {tag = "col gap-medium size-full-0 auto-y"},
                    {
                        Title = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 1,
                                Size = UDim2.new(0.8, 0, 0, 40),
                                radius = Radius.Medium,
                            }
                        ),
                        Item1 = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 2,
                                Size = UDim2.new(1, 0, 0, 50),
                                radius = Radius.Medium,
                            }
                        ),
                        Item2 = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 3,
                                Size = UDim2.new(1, 0, 0, 50),
                                radius = Radius.Medium,
                            }
                        ),
                        Item3 = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 4,
                                Size = UDim2.new(1, 0, 0, 50),
                                radius = Radius.Medium,
                            }
                        ),
                        Item4 = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 5,
                                Size = UDim2.new(1, 0, 0, 50),
                                radius = Radius.Medium,
                            }
                        ),
                        Item5 = React.createElement(
                            Skeleton,
                            {
                                LayoutOrder = 6,
                                Size = UDim2.new(1, 0, 0, 50),
                                radius = Radius.Medium,
                            }
                        ),
                    }
                )
            ),
        }
    )
end)