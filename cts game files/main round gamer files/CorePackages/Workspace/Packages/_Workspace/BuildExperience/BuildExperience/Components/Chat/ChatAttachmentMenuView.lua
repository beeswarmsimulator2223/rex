-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentMenuView
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

return function(a1)
    -- Line: 26
    -- upvalues: React (val), Menu (val), PopoverSide (val), PopoverAlign (val), InputSize (val), IconButton (val)
    -- upvalues: IconName (val), ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        Menu,
        {
            ref = a1.focusRootRef,
            isOpen = a1.isOpen,
            items = a1.items,
            side = PopoverSide.Top,
            align = PopoverAlign.Start,
            size = InputSize.Large,
            onPressedOutside = a1.onClose,
            LayoutOrder = a1.LayoutOrder,
            testId = ("%*.Menu"):format(a1.testId),
        },
        {
            Anchor = React.createElement(
                IconButton,
                {
                    isCircular = true,
                    icon = IconName.PlusSmall,
                    isDisabled = a1.isDisabled,
                    onActivated = a1.onToggle,
                    size = InputSize.Small,
                    variant = ButtonVariant.Standard,
                    testId = a1.testId,
                }
            ),
        }
    )
end