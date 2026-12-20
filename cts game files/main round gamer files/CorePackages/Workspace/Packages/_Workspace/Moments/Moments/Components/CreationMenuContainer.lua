-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.CreationMenuContainer
-- Decompile time: 1.08 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local CreationMenuView = require(Moments.Components.CreationMenuView)
local useCreationMenuViewModel = require(Moments.Components.useCreationMenuViewModel)
local ButtonVariant = Foundation.Enums.ButtonVariant

return function(a1)
    -- Line: 29
    -- upvalues: useCreationMenuViewModel (val), React (val), CreationMenuView (val)
    -- types: a1: table
    local v1 = useCreationMenuViewModel({
        onCreateFromCaptures = a1.onCreateFromCaptures,
        onCreateFromAvatar = a1.onCreateFromAvatar,
        onTriggerActivated = a1.onTriggerActivated,
    })
    return React.createElement(
        CreationMenuView,
        {
            layoutOrder = a1.layoutOrder,
            testId = a1.testId,
            buttonTestId = a1.buttonTestId,
            buttonVariant = a1.buttonVariant,
            isOpen = v1.isOpen,
            items = v1.items,
            menuRef = v1.menuRef,
            onToggle = v1.onToggle,
            onPressedOutside = v1.onPressedOutside,
        }
    )
end