-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiButton
-- Decompile time: 11.29 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local FFlagLuaAppSduiGameTileFeedback = (require(Parent.SharedFlags)).FFlagLuaAppSduiGameTileFeedback

return function(a1)
    -- Line: 45
    -- upvalues: React (val), Foundation (val), FFlagLuaAppSduiGameTileFeedback (val)
    -- types: a1: table
    return React.createElement(
        Foundation.Button,
        {
            ref = if not FFlagLuaAppSduiGameTileFeedback then nil else a1.buttonRef,
            AnchorPoint = a1.anchorPoint,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            Selectable = a1.selectable,
            Visible = a1.visible,
            ZIndex = a1.zIndex,
            cursor = a1.cursorType,
            fillBehavior = a1.fillBehavior,
            icon = a1.icon,
            inputDelay = a1.inputDelay,
            isDisabled = a1.isDisabled,
            isLoading = a1.isLoading,
            onActivated = a1.onActivated,
            size = a1.size,
            tag = a1.tag,
            testId = a1.testId,
            text = a1.text,
            variant = a1.variant,
            width = a1.width,
        }
    )
end