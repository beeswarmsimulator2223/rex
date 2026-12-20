-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Components.genericComponents.InterventionDialogLoadingSkeleton
-- Decompile time: 1.62 ms

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return React.memo(function()
    -- Line: 15
    -- upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val)
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y margin-top-small",
            testId = "intervention-dialog-loading-skeleton",
        },
        {
            Heading = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(0.6, 0, 0, v1.Size.Size_1100),
                    radius = Radius.Medium,
                }
            ),
            Body = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0, v1.Size.Size_3000),
                    radius = Radius.Medium,
                }
            ),
            Actions = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 3,
                    Size = UDim2.new(1, 0, 0, v1.Size.Size_800),
                    radius = Radius.Medium,
                }
            ),
        }
    )
end)