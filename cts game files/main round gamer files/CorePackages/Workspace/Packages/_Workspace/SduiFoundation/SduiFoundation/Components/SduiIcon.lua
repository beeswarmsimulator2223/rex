-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiIcon
-- Decompile time: 1.29 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

return React.memo(function(a1) -- Line: 32; upvalues: React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.Icon,
        {
            name = a1.name,
            style = a1.style,
            size = a1.size,
            variant = a1.variant,
            Rotation = a1.rotation,
            AnchorPoint = a1.anchorPoint,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            testId = a1.testId,
        },
        a1.children
    )
end)