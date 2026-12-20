-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.HiddenMessage
-- Decompile time: 2.70 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local ChatBubbleContainer = require(script.Parent.Bubble.ChatBubbleContainer)
local u21 = {
    isIncoming = false,
    hasTail = false,
    isPending = false,
    isRepliedTo = false,
    isPressed = false,
    innerPadding = 0,
    maxWidth = 180,
    LayoutOrder = 0,
    isLastMessageInMessageGroup = false,
}

return function(a1)
    -- Line: 39
    -- upvalues: Cryo (val), u21 (val), Foundation (val), React (val), ChatBubbleContainer (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u21, a1)
    local v2 = Foundation.Hooks.useTokens()
    local createElement = React.createElement
    local v3 = {
        isIncoming = v1.isIncoming,
        hasTail = v1.hasTail,
        isPending = v1.isPending,
        padding = {
            top = UDim.new(0, v2.Padding.Small),
            bottom = UDim.new(0, v2.Padding.Small),
            left = UDim.new(0, v2.Padding.Medium),
            right = UDim.new(0, v2.Padding.Medium),
        },
        LayoutOrder = v1.LayoutOrder,
        isRepliedTo = v1.isRepliedTo,
        isPressed = v1.isPressed,
        isLastMessageInMessageGroup = v1.isLastMessageInMessageGroup,
        bubbleRef = v1.bubbleRef,
    }
    v3[React.Change.AbsoluteSize] = v1[React.Change.AbsoluteSize]

    return createElement(
        ChatBubbleContainer,
        v3,
        {
            IconContainer = React.createElement(
                Foundation.View,
                {
                    tag = "row align-x-center align-y-center content-muted",
                    Size = UDim2.fromOffset(180 - v2.Padding.Medium * 2, 40 - v2.Padding.Small * 2),
                },
                {
                    LockIcon = React.createElement(
                        Foundation.Icon,
                        {
                            name = Foundation.Enums.IconName.LockClosed,
                            size = Foundation.Enums.IconSize.Medium,
                            variant = Foundation.Enums.IconVariant.Regular,
                        }
                    ),
                }
            ),
        }
    )
end