-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.addMessage
-- Decompile time: 1.23 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local ArgCheck = require(Parent.ArgCheck)

return function(a1, a2, a3) -- Line: 6; upvalues: ArgCheck (val); types: a3: boolean?
    ArgCheck.isType(a1, "table", "addMessage.messages")
    ArgCheck.isType(a2, "string", "addMessage.value")

    if a2 == "" then
        return a1
    end

    table.insert(
        a1,
        a3 and {placeId = a2} or {content = a2}
    )

    return a1
end