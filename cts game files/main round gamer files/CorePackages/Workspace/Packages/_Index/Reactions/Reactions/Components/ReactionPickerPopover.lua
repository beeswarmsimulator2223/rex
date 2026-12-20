-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Components.ReactionPickerPopover
-- Decompile time: 4.01 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local ReactionPicker = require(Reactions.Components.ReactionPicker)
require(Reactions.Enums.ReactionSize)
require(Reactions.Enums.ReactionType)

local usePressGestures = require(Reactions.Hooks.usePressGestures)
local useReactionDragSelect = require(Reactions.Hooks.useReactionDragSelect)
local toGuiSpace = require(Reactions.Utils.toGuiSpace)
local Popover = Foundation.Popover
local PopoverSide = Foundation.Enums.PopoverSide
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local u54 = {
    [Enum.KeyCode.ButtonB] = "NavigateBack",
    [Enum.KeyCode.Escape] = "NavigateBack",
}

return function(a1)
    -- Line: 66
    -- upvalues: useTokens (val), useReactionDragSelect (val), usePressGestures (val), toGuiSpace (val), React (val)
    -- upvalues: InputHandlers (val), useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), u54 (val)
    -- upvalues: Popover (val), PopoverSide (val), Radius (val), ReactionPicker (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useReactionDragSelect(a1.onReactionSelected)
    local onOpen = a1.onOpen
    local onDoubleTap = a1.onDoubleTap

    usePressGestures(
        a1.anchorRef,
        {
            onTap = a1.onTap or onOpen,
            onDoubleTap = if not onDoubleTap then
                nil
            else
                function(a1_2)
                    -- Line: 75
                    -- upvalues: a1 (val), onDoubleTap (val), toGuiSpace (upval)
                    -- types: a1_2: userdata
                    local current = a1.anchorRef.current
                    onDoubleTap(if typeof(current) ~= "Instance" then a1_2 else toGuiSpace(a1_2, current))
                end,
            onHold = if not onOpen then
                nil
            else
                function() -- Line: 83; upvalues: a1 (val), onOpen (val)
                    if not a1.isOpen then
                        onOpen()
                    end
                end,
            onHoldMoved = v2.onDragMoved,
            onHoldEnded = v2.onDragEnded,
            holdDuration = a1.holdDuration,
        }
    )

    local onDismiss = a1.onDismiss
    local v3 = {onDismiss}
    local v4 = useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isFocusable = a1.isOpen,
        eventMap = u54,
        eventHandlers = React.useMemo(
            function() -- Line: 95; upvalues: InputHandlers (upval), onDismiss (val)
                return {
                    NavigateBack = {
                        handler = InputHandlers.onRelease(function() -- Line: 98; upvalues: onDismiss (upval)
                            if onDismiss then
                                onDismiss()
                            end
                        end),
                    },
                }
            end,
            v3
        ),
    })
    local createElement = React.createElement
    local Root = Popover.Root
    local v5 = {isOpen = a1.isOpen}
    local v6 = {
        Anchor = React.createElement(
            Popover.Anchor,
            {anchorRef = a1.anchorRef}
        ),
    }
    local createElement_3 = React.createElement
    local Content = Popover.Content
    local v7 = {hasArrow = false}
    local side = a1.side or PopoverSide.Top
    v7.side = side
    v7.align = a1.align
    local radius = a1.radius or Radius.Circle
    v7.radius = radius
    v7.backgroundStyle = v1.Color.None
    v7.onPressedOutside = onDismiss
    v7.ref = v4
    v6.Content = createElement_3(
        Content,
        v7,
        {
            Picker = React.createElement(
                ReactionPicker,
                {
                    onReactionSelected = a1.onReactionSelected,
                    selectedReactions = a1.selectedReactions,
                    reactions = a1.reactions,
                    reactionSize = a1.reactionSize,
                    radius = a1.radius,
                    backgroundStyle = a1.backgroundStyle,
                    hoveredReaction = v2.hoveredReaction,
                    getButtonRef = v2.getButtonRef,
                    testId = a1.testId,
                }
            ),
        }
    )

    return createElement(Root, v5, v6)
end