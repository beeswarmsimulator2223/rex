-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.PopoverArrow
-- Decompile time: 1.31 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)

return function(a1) -- Line: 17; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            Rotation = 45,
            tag = "anchor-center-center",
            Size = UDim2.fromOffset(a1.size, a1.size),
            Position = a1.position,
            ZIndex = a1.ZIndex,
            backgroundStyle = a1.backgroundStyle,
            testId = a1.testId,
        }
    )
end