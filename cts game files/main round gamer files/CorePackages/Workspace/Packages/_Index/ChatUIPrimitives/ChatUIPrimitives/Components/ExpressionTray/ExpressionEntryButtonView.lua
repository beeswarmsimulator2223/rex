-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ExpressionTray.ExpressionEntryButtonView
-- Decompile time: 1.22 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local u12 = {name = "lightning-bolt", variant = "Regular"}

return React.memo(function(a1) -- Line: 31; upvalues: React (val), Foundation (val), u12 (val); types: a1: table
    if a1.isFullWidth then
        return React.createElement(
            Foundation.Button,
            {
                fillBehavior = Foundation.Enums.FillBehavior.Fit,
                onActivated = a1.onActivated,
                text = a1.text or "",
                variant = Foundation.Enums.ButtonVariant.Standard,
                width = UDim.new(1, 0),
                ref = a1.buttonRef,
            }
        )
    end

    local icon = a1.icon or u12
    local v1 = if not a1.isActive then icon else {variant = "Filled", name = icon.name}
    local createElement_2 = React.createElement
    local IconButton = Foundation.IconButton
    local v2 = {
        isCircular = true,
        isDisabled = false,
        icon = v1,
        variant = Foundation.Enums.ButtonVariant.Standard,
    }
    local size = if a1.size == nil then Foundation.Enums.InputSize.Small else a1.size
    v2.size = size
    v2.onActivated = a1.onActivated
    v2.ref = a1.buttonRef

    return createElement_2(IconButton, v2)
end)