-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyUserOverflowMenu.SquadLobbyUserOverflowMenuView
-- Decompile time: 2.26 ms

local Parent = script:FindFirstAncestor("Squads").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local BuilderIcons = require(Parent.BuilderIcons)
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

return function(a1)
    -- Line: 23
    -- upvalues: Foundation (val), React (val), InputSize (val), PopoverSide (val), PopoverAlign (val)
    -- upvalues: BuilderIcons (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()

    if #a1.items == 0 then
        return nil
    end

    return React.createElement(
        Foundation.Menu,
        {
            ZIndex = 5,
            isOpen = a1.isOpen,
            items = a1.items,
            size = InputSize.Medium,
            side = PopoverSide.Bottom,
            align = PopoverAlign.End,
            onPressedOutside = a1.onClose,
            ref = a1.menuRef,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -v1.Padding.Small, 0, v1.Padding.Small),
            testId = ("%*--menu"):format(a1.testId),
        },
        {
            Trigger = React.createElement(
                Foundation.IconButton,
                {
                    isCircular = true,
                    icon = BuilderIcons.Icon.ThreeDotsHorizontal,
                    size = InputSize.Small,
                    variant = ButtonVariant.Utility,
                    onActivated = a1.onTriggerActivated,
                    testId = ("%*--trigger"):format(a1.testId),
                }
            ),
        }
    )
end