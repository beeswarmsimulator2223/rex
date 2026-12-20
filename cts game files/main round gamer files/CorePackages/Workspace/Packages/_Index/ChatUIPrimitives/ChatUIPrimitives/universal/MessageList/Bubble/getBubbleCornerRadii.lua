-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Bubble.getBubbleCornerRadii
-- Decompile time: 0.51 ms

require(script.Parent.Parent.groupMessages)
require(script.Parent.Types)

return function(a1, a2, a3) -- Line: 8; types: a3: number
    local v1 = if not a1.isFirst then 0 else a3
    local v2 = if not a1.isLast then 0 else a3

    if a2 == "left" then
        return {topLeft = v1, topRight = a3, bottomLeft = v2, bottomRight = a3}
    end

    return {topLeft = a3, topRight = v1, bottomLeft = a3, bottomRight = v2}
end