-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ExpressionTray.ExpressionFlyOutView
-- Decompile time: 1.61 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useDismissOnEscapeOrMenu = require(ChatUIPrimitives.Hooks.useDismissOnEscapeOrMenu)
local u16 = {
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
}

return React.memo(function(a1)
    -- Line: 39
    -- upvalues: useDismissOnEscapeOrMenu (val), React (val), Foundation (val), u16 (val)
    -- types: a1: table
    useDismissOnEscapeOrMenu(a1.isOpen, a1.onPressedOutside)
    return React.createElement(
        Foundation.Popover.Root,
        {isOpen = a1.isOpen},
        {
            Anchor = React.createElement(
                Foundation.Popover.Anchor,
                nil,
                {
                    AnchorWrapper = React.createElement(
                        Foundation.View,
                        {
                            tag = "col align-x-center align-y-bottom size-0-full auto-x",
                            padding = if not a1.addTopPadding then nil else {top = UDim.new(0, 6)},
                        },
                        {Button = a1.anchorContent}
                    ),
                }
            ),
            Content = React.createElement(
                Foundation.Popover.Content,
                {
                    hasArrow = false,
                    side = {offset = 7, position = Foundation.Enums.PopoverSide.Right},
                    align = {offset = 3, position = Foundation.Enums.PopoverAlign.Start},
                    radius = Foundation.Enums.Radius.Medium,
                    onPressedOutside = a1.onPressedOutside,
                },
                {
                    ContentWrapper = React.createElement(
                        Foundation.View,
                        {
                            Size = UDim2.fromOffset(a1.width or 360, a1.height or 240),
                            ref = a1.contentRef,
                            selectionGroup = if not a1.focusNavEnabled then nil else u16,
                        },
                        {Container = a1.content}
                    ),
                }
            ),
        }
    )
end)