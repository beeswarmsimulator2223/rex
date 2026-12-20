-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiStatusBadge
-- Decompile time: 1.23 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local StatusBadge = Foundation.StatusBadge

return React.memo(function(a1) -- Line: 28; upvalues: React (val), StatusBadge (val); types: a1: table
    return React.createElement(
        StatusBadge,
        {
            text = a1.text or "",
            variant = a1.variant,
            shape = a1.shape,
            size = a1.size,
            testId = a1.testId,
            AnchorPoint = a1.anchorPoint,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
        }
    )
end)