-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiIconButton
-- Decompile time: 1.50 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local IconButton = Foundation.IconButton

local function u16() -- Line: 10
end

return React.memo(function(a1) -- Line: 31; upvalues: React (val), IconButton (val), u16 (val); types: a1: table
    if a1.icon and a1.icon.name then
        local createElement = React.createElement
        local v1 = {
            icon = a1.icon,
            isCircular = a1.isCircular,
            width = a1.width,
            size = a1.size,
            variant = a1.variant,
        }
        local onActivated = a1.onActivated or u16
        v1.onActivated = onActivated
        v1.LayoutOrder = a1.layoutOrder
        v1.AnchorPoint = a1.anchorPoint
        v1.Position = a1.position
        v1.Visible = a1.visible
        v1.ZIndex = a1.zIndex
        v1.isDisabled = a1.isDisabled
        v1.testId = a1.testId

        return createElement(IconButton, v1)
    end

    return nil
end)