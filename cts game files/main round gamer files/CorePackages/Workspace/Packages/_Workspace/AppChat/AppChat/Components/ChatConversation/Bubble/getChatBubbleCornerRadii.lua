-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Bubble.getChatBubbleCornerRadii
-- Decompile time: 1.85 ms

local ChatBubbleEnum = require(script.Parent.ChatBubbleEnum)
local MessageGroupShape = require(script.Parent.Parent.Grouping.MessageGroupShape)
local getGroupCornerRadii = require(script.Parent.Parent.Grouping.getGroupCornerRadii)
local u19 = {}
u19[ChatBubbleEnum.BUBBLE_VARIANTS.SINGLE] = MessageGroupShape.Position.Only
u19[ChatBubbleEnum.BUBBLE_VARIANTS.TOP] = MessageGroupShape.Position.First
u19[ChatBubbleEnum.BUBBLE_VARIANTS.MIDDLE] = MessageGroupShape.Position.Middle
u19[ChatBubbleEnum.BUBBLE_VARIANTS.BOTTOM] = MessageGroupShape.Position.Last

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: getGroupCornerRadii (val), MessageGroupShape (val), u19 (val)
    -- types: a2: boolean, a3: number
    local v1 = {}
    local Incoming = if not a2 then
        MessageGroupShape.Direction.Outgoing
    else
        MessageGroupShape.Direction.Incoming
    v1.direction = Incoming
    v1.position = u19[a1]

    return getGroupCornerRadii(v1, a3)
end