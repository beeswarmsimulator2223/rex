-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsTab.ExperienceResultsLoadingSkeleton
-- Decompile time: 3.37 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 19
    -- upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-medium",
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.new(1, 0, 0, v1.Size.Size_2000),
            testId = ("%*.LoadingSkeleton.%*"):format(a1.testIdPrefix, a1.index),
        },
        {
            ThumbnailContainer = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    Size = UDim2.fromOffset(v1.Size.Size_1400, v1.Size.Size_1400),
                },
                {
                    Thumbnail = React.createElement(
                        Skeleton,
                        {Size = UDim2.fromScale(1, 1), radius = Radius.Medium}
                    ),
                }
            ),
            Details = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col fill gap-small size-full-0 auto-y"},
                {
                    Title = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.new(0.72, 0, 0, v1.Size.Size_400),
                            radius = Radius.Small,
                        }
                    ),
                    Description = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.new(0.44, 0, 0, v1.Size.Size_250),
                            radius = Radius.Small,
                        }
                    ),
                }
            ),
        }
    )
end