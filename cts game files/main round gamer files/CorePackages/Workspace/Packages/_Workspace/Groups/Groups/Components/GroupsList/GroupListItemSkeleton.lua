-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupsList.GroupListItemSkeleton
-- Decompile time: 1.82 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Skeleton = Foundation.Skeleton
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
            tag = "row gap-large align-y-center padding-small radius-medium",
            Size = UDim2.new(1, 0, 0, 54),
            LayoutOrder = a1.layoutOrder,
        },
        {
            ThumbnailContainer = React.createElement(
                View,
                {LayoutOrder = 1, Size = UDim2.fromOffset(38, 38)},
                {
                    ThumbnailSkeleton = React.createElement(
                        Skeleton,
                        {Size = UDim2.fromScale(1, 1), radius = Radius.Medium}
                    ),
                }
            ),
            Details = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col size-full-0 auto-y fill gap-small"},
                {
                    NameSkeleton = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 1,
                            Size = UDim2.new(0.7, 0, 0, v1.Size.Size_350),
                            radius = Radius.Small,
                        }
                    ),
                    MetaSkeleton = React.createElement(
                        Skeleton,
                        {
                            LayoutOrder = 2,
                            Size = UDim2.new(0.5, 0, 0, v1.Size.Size_250),
                            radius = Radius.Small,
                        }
                    ),
                }
            ),
        }
    )
end