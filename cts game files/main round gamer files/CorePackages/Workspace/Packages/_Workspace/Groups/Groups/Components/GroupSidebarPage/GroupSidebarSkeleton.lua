-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupSidebarPage.GroupSidebarSkeleton
-- Decompile time: 4.44 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius

local function SkeletonRow(a1) -- Line: 25; upvalues: Foundation (val), React (val), Radius (val); types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-large size-full-1200 padding-y-xsmall padding-left-medium padding-right-small",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Leading = React.createElement(
                Foundation.View,
                {tag = "col align-x-center align-y-center size-600-full", LayoutOrder = 1},
                {
                    LeadingSkeleton = React.createElement(
                        Foundation.Skeleton,
                        {
                            Size = UDim2.fromOffset(v1.Size.Size_600, v1.Size.Size_600),
                            radius = Radius.Small,
                        }
                    ),
                }
            ),
            Name = React.createElement(
                Foundation.View,
                {tag = "row align-y-center fill size-0-full", LayoutOrder = 2},
                {
                    NameSkeleton = React.createElement(
                        Foundation.View,
                        {
                            Size = UDim2.new(1, 0, 0, v1.Size.Size_350),
                            sizeConstraint = {MaxSize = Vector2.new(200, (1 / 0))},
                        },
                        {
                            Bar = React.createElement(
                                Foundation.Skeleton,
                                {Size = UDim2.fromScale(1, 1), radius = Radius.Small}
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

return function() -- Line: 59; upvalues: Foundation (val), React (val), SkeletonRow (val)
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local v3 = {}

    for i = 1, 3 do
        v1 = ("Row_%*"):format(i)
        v3[v1] = (React.createElement(
            SkeletonRow,
            {layoutOrder = i}
        ))
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "col gap-xxsmall size-full-0 auto-y",
            testId = "GroupSidebar.Skeleton",
            padding = {
                top = UDim.new(0, v2.Padding.Medium),
                left = UDim.new(0, v2.Padding.Medium),
                right = UDim.new(0, v2.Padding.Medium),
            },
        },
        v3
    )
end