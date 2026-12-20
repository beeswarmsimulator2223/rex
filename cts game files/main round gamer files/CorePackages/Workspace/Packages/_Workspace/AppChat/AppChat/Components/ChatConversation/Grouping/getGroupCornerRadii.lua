-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Grouping.getGroupCornerRadii
-- Decompile time: 0.96 ms

local MessageGroupShape = require(script.Parent.MessageGroupShape)
local Direction = MessageGroupShape.Direction
local Position = MessageGroupShape.Position

return function(a1, a2) -- Line: 15; upvalues: Position (val), Direction (val); types: a2: number
    if a1.position == Position.Only then
        return {topLeft = a2, topRight = a2, bottomLeft = a2, bottomRight = a2}
    end

    local v1 = if a1.position ~= Position.First then 0 else a2
    local v2 = if a1.position ~= Position.Last then 0 else a2

    if a1.direction == Direction.Incoming then
        return {topLeft = v1, topRight = a2, bottomLeft = v2, bottomRight = a2}
    end

    return {topLeft = a2, topRight = v1, bottomLeft = a2, bottomRight = v2}
end