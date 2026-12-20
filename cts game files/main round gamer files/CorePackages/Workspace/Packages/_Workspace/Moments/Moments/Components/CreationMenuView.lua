-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.CreationMenuView
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PlusLarge = BuilderIcons.Icon.PlusLarge
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 35
    -- upvalues: React (val), Menu (val), Foundation (val), IconButton (val), PlusLarge (val), ButtonVariant (val)
    -- upvalues: InputSize (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        align = Foundation.Enums.PopoverAlign.End,
        isOpen = a1.isOpen,
        items = a1.items,
        LayoutOrder = a1.layoutOrder,
        onPressedOutside = a1.onPressedOutside,
        ref = a1.menuRef,
        side = Foundation.Enums.PopoverSide.Bottom,
        testId = a1.testId,
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {
        isCircular = true,
        Selectable = true,
        LayoutOrder = a1.layoutOrder,
        icon = PlusLarge,
        onActivated = a1.onToggle,
    }
    local buttonVariant = a1.buttonVariant or ButtonVariant.Utility
    v3.variant = buttonVariant
    v3.size = InputSize.Medium
    v3.testId = a1.buttonTestId or "--moments-creation-menu-button"
    v2.Trigger = createElement_2(IconButton, v3)

    return createElement(Menu, v1, v2)
end