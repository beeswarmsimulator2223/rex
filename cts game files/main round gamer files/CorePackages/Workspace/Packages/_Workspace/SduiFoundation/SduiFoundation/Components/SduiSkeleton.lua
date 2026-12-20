-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiSkeleton
-- Decompile time: 1.66 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local Skeleton = Foundation.Skeleton

return React.memo(function(a1) -- Line: 28; upvalues: React (val), Skeleton (val); types: a1: table
    return React.createElement(
        Skeleton,
        {
            radius = a1.radius,
            Size = a1.size,
            LayoutOrder = a1.layoutOrder,
            AnchorPoint = a1.anchorPoint,
            Position = a1.position,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            testId = a1.testId,
        }
    )
end)