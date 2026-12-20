-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiStatusIndicator
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local StatusIndicator = Foundation.StatusIndicator
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: StatusIndicatorVariant (val), React (val), StatusIndicator (val)
    -- types: a1: table
    local v1 = if not a1.variant then nil else StatusIndicatorVariant[a1.variant]
    local value = a1.value

    if value ~= nil then
        return React.createElement(
            StatusIndicator,
            {
                variant = v1,
                value = value,
                max = a1.max,
                size = a1.size,
                mask = a1.mask,
                testId = a1.testId,
                AnchorPoint = a1.anchorPoint,
                LayoutOrder = a1.layoutOrder,
                Position = a1.position,
                Visible = a1.visible,
                ZIndex = a1.zIndex,
            }
        )
    end

    return React.createElement(
        StatusIndicator,
        {
            variant = v1,
            shape = a1.shape,
            size = a1.size,
            mask = a1.mask,
            testId = a1.testId,
            AnchorPoint = a1.anchorPoint,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
        }
    )
end)