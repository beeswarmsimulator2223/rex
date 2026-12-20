-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.AdsManagerMenuButtonView
-- Decompile time: 1.59 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

return function(a1)
    -- Line: 28
    -- upvalues: React (val), Menu (val), PopoverAlign (val), PopoverSide (val), IconButton (val), IconName (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        Menu,
        {
            LayoutOrder = a1.layoutOrder,
            align = PopoverAlign.End,
            isOpen = a1.isMenuOpen,
            items = a1.menuItems,
            onActivated = a1.onItemActivated,
            onPressedOutside = a1.onCloseMenu,
            side = PopoverSide.Bottom,
            size = a1.menuSize,
            testId = ("%*.Menu"):format(a1.testId),
            width = UDim.new(0, a1.menuWidth),
        },
        {
            Button = React.createElement(
                IconButton,
                {
                    isCircular = true,
                    icon = IconName.ThreeDotsHorizontal,
                    onActivated = a1.onToggleMenu,
                    size = a1.buttonSize,
                    testId = ("%*.Button"):format(a1.testId),
                    variant = ButtonVariant.Utility,
                }
            ),
        }
    )
end