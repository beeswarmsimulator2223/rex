-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Components.MenuButton
-- Decompile time: 1.10 ms

local Parent = script.Parent.Parent.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local View = Foundation.View
local Button = Foundation.Button
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant

return function(a1)
    -- Line: 22
    -- upvalues: React (val), View (val), Button (val), ButtonSize (val), ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "bg-action-subtle align-x-center align-y-center auto-xy padding-bottom-medium",
            AnchorPoint = a1.AnchorPoint,
            LayoutOrder = a1.LayoutOrder,
            Position = a1.Position,
        },
        {
            ShowMoreButton = React.createElement(
                Button,
                {
                    onActivated = a1.onActivated,
                    size = ButtonSize.Small,
                    text = a1.text,
                    variant = ButtonVariant.Subtle,
                }
            ),
        }
    )
end