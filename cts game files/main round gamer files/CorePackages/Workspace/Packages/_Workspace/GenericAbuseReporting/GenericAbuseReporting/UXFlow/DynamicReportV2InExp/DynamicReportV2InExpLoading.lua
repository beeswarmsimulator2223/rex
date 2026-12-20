-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.UXFlow.DynamicReportV2InExp.DynamicReportV2InExpLoading
-- Decompile time: 3.86 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local LayoutSlots = require(GenericAbuseReporting.BeduiV2.Components.LayoutSlots)
local Layout = LayoutSlots.inlineSlots.Layout
local OverlaidControlsProvider = LayoutSlots.OverlaidControlsProvider
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: React (val), OverlaidControlsProvider (val), Layout (val), Skeleton (val), Radius (val), View (val)
    -- types: a1: table
    return React.createElement(
        OverlaidControlsProvider,
        {value = a1.shouldUseOverlaidControls},
        {
            Layout = React.createElement(
                Layout,
                {
                    body = React.createElement(
                        React.Fragment,
                        nil,
                        {
                            Title = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 1,
                                    Size = UDim2.new(0.8, 0, 0, 40),
                                    radius = Radius.Medium,
                                }
                            ),
                            Items = React.createElement(
                                View,
                                {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = 2},
                                {
                                    Item1 = React.createElement(
                                        Skeleton,
                                        {
                                            Size = UDim2.new(1, 0, 0, 50),
                                            radius = Radius.Medium,
                                        }
                                    ),
                                    Item2 = React.createElement(
                                        Skeleton,
                                        {
                                            Size = UDim2.new(1, 0, 0, 50),
                                            radius = Radius.Medium,
                                        }
                                    ),
                                    Item3 = React.createElement(
                                        Skeleton,
                                        {
                                            Size = UDim2.new(1, 0, 0, 50),
                                            radius = Radius.Medium,
                                        }
                                    ),
                                    Item4 = React.createElement(
                                        Skeleton,
                                        {
                                            Size = UDim2.new(1, 0, 0, 50),
                                            radius = Radius.Medium,
                                        }
                                    ),
                                    Item5 = React.createElement(
                                        Skeleton,
                                        {
                                            Size = UDim2.new(1, 0, 0, 50),
                                            radius = Radius.Medium,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)