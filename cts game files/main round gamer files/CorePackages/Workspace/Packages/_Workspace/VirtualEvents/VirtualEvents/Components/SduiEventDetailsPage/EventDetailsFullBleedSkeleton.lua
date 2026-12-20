-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.SduiEventDetailsPage.EventDetailsFullBleedSkeleton
-- Decompile time: 1.86 ms

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

return React.memo(function()
    -- Line: 15
    -- upvalues: useTokens (val), React (val), View (val), Skeleton (val), Radius (val)
    return React.createElement(
        View,
        {ClipsDescendants = true, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
        {
            Skeleton = React.createElement(
                Skeleton,
                {
                    Size = UDim2.new(1, 0, 1, (useTokens()).Radius.Large),
                    radius = Radius.Large,
                }
            ),
        }
    )
end)