-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiBadge
-- Decompile time: 3.59 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local Badge = Foundation.Badge
local FFlagSduiBadgeShape = (require(Parent.SharedFlags)).FFlagSduiBadgeShape

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: React (val), Badge (val), FFlagSduiBadgeShape (val)
    -- types: a1: table
    return React.createElement(
        Badge,
        {
            text = a1.text,
            icon = a1.icon,
            variant = a1.variant,
            shape = if not FFlagSduiBadgeShape then nil else a1.shape,
            testId = a1.testId,
            onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
            onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
            AnchorPoint = a1.anchorPoint,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
        }
    )
end)