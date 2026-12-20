-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Grouping.toMessageGroupShape
-- Decompile time: 1.35 ms

local AppChat = script:FindFirstAncestor("AppChat")
local MessageGroupShape = require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

return function(a1, a2, a3, a4)
    -- Line: 7
    -- upvalues: MessageGroupShape (val)
    -- types: a1: boolean?, a2: boolean?, a3: boolean?, a4: boolean?
    local Only = if not a1 then
        if not a3 then
            if not a1 then
                if not a2 then
                    MessageGroupShape.Position.Middle
                else
                    MessageGroupShape.Position.Last
            else
                MessageGroupShape.Position.First
        else
            MessageGroupShape.Position.Only
    else
        if a2 then
            MessageGroupShape.Position.Only
        else
            if not a3 then
                if not a1 then
                    if not a2 then
                        MessageGroupShape.Position.Middle
                    else
                        MessageGroupShape.Position.Last
                else
                    MessageGroupShape.Position.First
            else
                MessageGroupShape.Position.Only
    local v1 = {}
    local Incoming = if not a4 then
        MessageGroupShape.Direction.Outgoing
    else
        MessageGroupShape.Direction.Incoming
    v1.direction = Incoming
    v1.position = Only

    return v1
end