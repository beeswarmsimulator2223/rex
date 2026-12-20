-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftIconButton.GiftIconButtonView
-- Decompile time: 0.89 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local IconButton = Foundation.IconButton
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize

return React.memo(function(a1)
    -- Line: 19
    -- upvalues: React (val), IconButton (val), IconName (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        IconButton,
        {
            testId = "gift-icon-button",
            icon = IconName.GiftBox,
            onActivated = a1.onActivated,
            isCircular = a1.isCircular == true,
            isDisabled = a1.isDisabled,
            LayoutOrder = a1.LayoutOrder,
            size = InputSize.Medium,
            variant = ButtonVariant.Standard,
        }
    )
end)