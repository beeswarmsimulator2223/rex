-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.CommentActionsMenu
-- Decompile time: 3.54 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local BuilderIcons = require(Parent.BuilderIcons)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local ThreeDotsHorizontal = BuilderIcons.Icon.ThreeDotsHorizontal
local u35 = {}
u35[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u35[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

return function(a1)
    -- Line: 38
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u35 (val), Foundation (val), PopoverSide (val)
    -- upvalues: PopoverAlign (val), ThreeDotsHorizontal (val), InputSize (val)
    local onClose = a1.onClose
    local v1 = {onClose}
    local v2 = useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isFocusable = a1.isOpen,
        eventMap = u35,
        eventHandlers = React.useMemo(
            function()
                -- Line: 40
                -- upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 43; upvalues: onClose (upval)
                        onClose()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v1
        ),
    })
    local createElement = React.createElement
    local Menu = Foundation.Menu
    local v3 = {isOpen = a1.isOpen, items = a1.items}
    local Top = if a1.anchorRef == nil then PopoverSide.Bottom else PopoverSide.Top
    v3.side = Top
    v3.align = PopoverAlign.End
    v3.anchorRef = a1.anchorRef
    v3.onPressedOutside = onClose
    v3.ref = v2
    v3.LayoutOrder = a1.LayoutOrder
    v3.testId = ("moments-comment-actions-menu-%*"):format(a1.commentId)

    return createElement(
        Menu,
        v3,
        if a1.anchorRef ~= nil then
            nil
        else
            {
                Button = React.createElement(
                    Foundation.IconButton,
                    {
                        isCircular = true,
                        icon = ThreeDotsHorizontal,
                        size = InputSize.XSmall,
                        onActivated = a1.onButtonActivated,
                        testId = ("moments-comment-actions-button-%*"):format(a1.commentId),
                    }
                ),
            }
    )
end